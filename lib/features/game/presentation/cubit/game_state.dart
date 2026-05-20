import '../../domain/entities/cell_entity.dart';
import '../../domain/entities/clue_entity.dart';

class GameState {
  final String topic;
  final List<CellEntity> cells;
  final int gridSize;
  final List<int> currentSelection;
  final int? startIndex;
  final List<ClueEntity> clues;
  final List<String> foundWords;
  final String? lastFoundWord;
  final String category;
  final int energyUnits;
  final int elapsedSeconds;
  final bool isLoading;
  final String? errorMessage;

  const GameState({
    this.topic = '',
    this.cells = const [],
    this.gridSize = 0,
    this.currentSelection = const [],
    this.startIndex,
    this.clues = const [],
    this.foundWords = const [],
    this.lastFoundWord,
    this.category = '',
    this.energyUnits = 0,
    this.elapsedSeconds = 0,
    this.isLoading = false,
    this.errorMessage,
  });

  List<String> get targetWords => clues.map((ClueEntity c) => c.word).toList();

  /// Unsolved clues first, solved clues at the bottom (stable within each group).
  List<ClueEntity> get displayClues {
    final List<ClueEntity> unsolved = clues
        .where((ClueEntity c) => !c.isFound)
        .toList()
      ..sort((ClueEntity a, ClueEntity b) => a.clueIndex.compareTo(b.clueIndex));
    final List<ClueEntity> solved = clues
        .where((ClueEntity c) => c.isFound)
        .toList()
      ..sort((ClueEntity a, ClueEntity b) => a.clueIndex.compareTo(b.clueIndex));
    return <ClueEntity>[...unsolved, ...solved];
  }

  bool get isReady => cells.isNotEmpty && !isLoading;

  bool get isCompleted =>
      clues.isNotEmpty && clues.every((ClueEntity clue) => clue.isFound);

  GameState copyWith({
    String? topic,
    List<CellEntity>? cells,
    int? gridSize,
    List<int>? currentSelection,
    int? startIndex,
    List<ClueEntity>? clues,
    List<String>? foundWords,
    String? lastFoundWord,
    String? category,
    int? energyUnits,
    int? elapsedSeconds,
    bool? isLoading,
    String? errorMessage,
    bool clearStartIndex = false,
    bool clearLastFoundWord = false,
    bool clearErrorMessage = false,
  }) {
    return GameState(
      topic: topic ?? this.topic,
      cells: cells ?? this.cells,
      gridSize: gridSize ?? this.gridSize,
      currentSelection: currentSelection ?? this.currentSelection,
      startIndex: clearStartIndex ? null : (startIndex ?? this.startIndex),
      clues: clues ?? this.clues,
      foundWords: foundWords ?? this.foundWords,
      lastFoundWord:
          clearLastFoundWord ? null : (lastFoundWord ?? this.lastFoundWord),
      category: category ?? this.category,
      energyUnits: energyUnits ?? this.energyUnits,
      elapsedSeconds: elapsedSeconds ?? this.elapsedSeconds,
      isLoading: isLoading ?? this.isLoading,
      errorMessage:
          clearErrorMessage ? null : (errorMessage ?? this.errorMessage),
    );
  }
}
