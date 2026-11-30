import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/cell_entity.dart';
import '../../domain/entities/clue_entity.dart';
import '../../domain/entities/game_session_entity.dart';
import '../../domain/services/word_search_solver.dart';
import '../../domain/usecases/get_initial_game_session_use_case.dart';
import 'game_state.dart';

class GameCubit extends Cubit<GameState> {
  GameCubit(
    this._getInitialGameSessionUseCase, {
    WordSearchSolver solver = const WordSearchSolver(),
  }) : _solver = solver,
       super(const GameState());

  final GetInitialGameSessionUseCase _getInitialGameSessionUseCase;
  final WordSearchSolver _solver;
  Timer? _timer;

  Future<void> loadGame({required String topic}) async {
    emit(state.copyWith(isLoading: true, clearErrorMessage: true));

    final result = await _getInitialGameSessionUseCase(
      GetInitialGameSessionParams(topic: topic),
    );

    result.fold(
      (failure) {
        emit(
          state.copyWith(
            isLoading: false,
            errorMessage: failure.message,
          ),
        );
      },
      _hydrateGame,
    );
  }

  void loadSession(GameSessionEntity session) {
    emit(state.copyWith(isLoading: true, clearErrorMessage: true));
    _hydrateGame(session);
  }

  void startSelection(int index) {
    if (_isSelectionLocked(index)) {
      return;
    }

    final List<CellEntity> updatedCells = _clearSelections(state.cells);
    updatedCells[index] = updatedCells[index].copyWith(isSelected: true);

    emit(
      state.copyWith(
        cells: updatedCells,
        currentSelection: <int>[index],
        startIndex: index,
        clearLastFoundWord: true,
      ),
    );
  }

  void updateSelection(int currentIndex) {
    if (state.startIndex == null || state.startIndex == currentIndex) {
      return;
    }

    final List<int> nextSelection = _buildSelectionPath(currentIndex);
    if (nextSelection.isEmpty) {
      return;
    }

    final List<CellEntity> updatedCells = _clearSelections(state.cells);
    for (final int index in nextSelection) {
      if (!updatedCells[index].isMatched) {
        updatedCells[index] = updatedCells[index].copyWith(isSelected: true);
      }
    }

    emit(state.copyWith(cells: updatedCells, currentSelection: nextSelection));
  }

  void submitSelection() {
    if (state.currentSelection.isEmpty) {
      return;
    }

    final ClueEntity? matchedClue = _findMatchingClue(state.currentSelection);
    final bool isMatch = matchedClue != null;

    final List<CellEntity> updatedCells =
        _applySelectionResult(isMatch, matchedClue?.colorIndex);
    final List<ClueEntity> updatedClues =
        _updateClues(matchedClue?.word, isMatch);
    final String? matchedWord = matchedClue?.word;
    final List<String> foundWords = isMatch && matchedWord != null
        ? <String>[...state.foundWords, matchedWord]
        : state.foundWords;

    emit(
      state.copyWith(
        cells: updatedCells,
        clues: updatedClues,
        currentSelection: const <int>[],
        clearStartIndex: true,
        lastFoundWord: matchedWord,
        clearLastFoundWord: !isMatch,
        foundWords: foundWords,
      ),
    );
  }

  void dismissFoundWordBanner() {
    emit(state.copyWith(clearLastFoundWord: true));
  }

  bool solvePuzzle() {
    if (state.clues.isEmpty) {
      return false;
    }

    final List<String> grid = state.cells
        .map((CellEntity cell) => cell.letter)
        .toList();
    final List<CellEntity> updatedCells = List<CellEntity>.from(state.cells);
    final List<ClueEntity> updatedClues = <ClueEntity>[];
    final List<String> foundWords = List<String>.from(state.foundWords);

    for (final ClueEntity clue in state.clues) {
      final List<int>? path = _solver.findWordPath(
        grid: grid,
        gridSize: state.gridSize,
        word: clue.word,
      );
      if (path == null) {
        return false;
      }

      for (final int index in path) {
        updatedCells[index] = updatedCells[index].copyWith(
          isSelected: false,
          isMatched: true,
          matchedColorIndex: clue.colorIndex,
        );
      }
      updatedClues.add(clue.copyWith(isFound: true, pathIndices: path));
      if (!foundWords.contains(clue.word)) {
        foundWords.add(clue.word);
      }
    }

    emit(
      state.copyWith(
        cells: updatedCells,
        clues: updatedClues,
        foundWords: foundWords,
        currentSelection: const <int>[],
        clearStartIndex: true,
        clearLastFoundWord: true,
      ),
    );
    return true;
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }

  void _hydrateGame(GameSessionEntity session) {
    _timer?.cancel();

    final List<CellEntity> cells = List<CellEntity>.generate(
      session.gridLetters.length,
      (int index) =>
          CellEntity(index: index, letter: session.gridLetters[index]),
    );

    emit(
      state.copyWith(
        topic: session.topic,
        gridSize: session.gridSize,
        cells: cells,
        clues: session.clues,
        category: session.category,
        foundWords: const <String>[],
        currentSelection: const <int>[],
        energyUnits: session.startingEnergy,
        elapsedSeconds: 0,
        isLoading: false,
        clearStartIndex: true,
        clearLastFoundWord: true,
        clearErrorMessage: true,
      ),
    );

    _timer = Timer.periodic(
      const Duration(seconds: 1),
      (_) => emit(state.copyWith(elapsedSeconds: state.elapsedSeconds + 1)),
    );
  }

  ClueEntity? _findMatchingClue(List<int> selection) {
    final List<int> forward = List<int>.from(selection);
    final List<int> backward = forward.reversed.toList();

    for (final ClueEntity clue in state.clues) {
      if (clue.isFound || clue.pathIndices.isEmpty) {
        continue;
      }
      if (_listsEqual(clue.pathIndices, forward) ||
          _listsEqual(clue.pathIndices, backward)) {
        return clue;
      }
    }
    return null;
  }

  bool _listsEqual(List<int> a, List<int> b) {
    if (a.length != b.length) {
      return false;
    }
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) {
        return false;
      }
    }
    return true;
  }

  bool _isSelectionLocked(int index) =>
      index >= state.cells.length || state.cells[index].isMatched;

  List<CellEntity> _clearSelections(List<CellEntity> source) {
    return source
        .map(
          (CellEntity cell) =>
              cell.isSelected ? cell.copyWith(isSelected: false) : cell,
        )
        .toList();
  }

  List<int> _buildSelectionPath(int currentIndex) {
    final int start = state.startIndex!;
    final int rowDelta =
        (currentIndex ~/ state.gridSize) - (start ~/ state.gridSize);
    final int columnDelta =
        (currentIndex % state.gridSize) - (start % state.gridSize);
    final bool isHorizontal = rowDelta == 0;
    final bool isVertical = columnDelta == 0;
    final bool isDiagonal = rowDelta.abs() == columnDelta.abs();

    if (!isHorizontal && !isVertical && !isDiagonal) {
      return const <int>[];
    }

    final int stepRow = rowDelta == 0 ? 0 : rowDelta ~/ rowDelta.abs();
    final int stepColumn =
        columnDelta == 0 ? 0 : columnDelta ~/ columnDelta.abs();
    final int length = isHorizontal ? columnDelta.abs() : rowDelta.abs();

    return List<int>.generate(length + 1, (int offset) {
      final int row = (start ~/ state.gridSize) + (stepRow * offset);
      final int column = (start % state.gridSize) + (stepColumn * offset);
      return (row * state.gridSize) + column;
    });
  }

  List<CellEntity> _applySelectionResult(bool isMatch, int? colorIndex) {
    final List<CellEntity> updatedCells = List<CellEntity>.from(state.cells);
    for (final int index in state.currentSelection) {
      final CellEntity cell = updatedCells[index];
      updatedCells[index] = cell.copyWith(
        isSelected: false,
        isMatched: isMatch || cell.isMatched,
        matchedColorIndex: isMatch ? colorIndex : cell.matchedColorIndex,
      );
    }
    return updatedCells;
  }

  List<ClueEntity> _updateClues(String? matchedWord, bool isMatch) {
    if (!isMatch || matchedWord == null) {
      return state.clues;
    }

    return state.clues
        .map(
          (ClueEntity clue) => clue.word == matchedWord
              ? clue.copyWith(isFound: true)
              : clue,
        )
        .toList();
  }
}
