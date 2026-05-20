import 'dart:math';

import '../../../../core/config/ai_config.dart';
import '../models/puzzle_response_model.dart';
import 'placed_puzzle_model.dart';

/// Builds a word-search grid with intersecting words on the client.
class PuzzleGridPlacer {
  PuzzleGridPlacer({Random? random}) : _random = random ?? Random();

  final Random _random;

  static const List<_Direction> _directions = <_Direction>[
    _Direction(0, 1),
    _Direction(0, -1),
    _Direction(1, 0),
    _Direction(-1, 0),
    _Direction(1, 1),
    _Direction(1, -1),
    _Direction(-1, 1),
    _Direction(-1, -1),
  ];

  PlacedPuzzleModel place(PuzzleResponseModel response) {
    // Detect if any word is Arabic
    final bool isArabic = response.words.any(
      (PuzzleWordModel w) => RegExp(r'[\u0600-\u06FF]').hasMatch(w.word),
    );

    final List<String> words =
        response.words
            .map(
              (PuzzleWordModel w) => isArabic ? w.word : w.word.toUpperCase(),
            )
            .toList()
          ..sort((String a, String b) => b.length.compareTo(a.length));

    Object? lastError;
    for (var attempt = 0; attempt < AiConfig.placerMaxAttempts; attempt++) {
      try {
        return _tryPlace(response, words, isArabic);
      } on FormatException catch (error) {
        lastError = error;
      }
    }

    throw lastError ?? const FormatException('Could not place words on grid');
  }

  PlacedPuzzleModel _tryPlace(
    PuzzleResponseModel response,
    List<String> sortedWords,
    bool isArabic,
  ) {
    final int gridSize = _computeGridSize(sortedWords);
    final List<String?> grid = List<String?>.filled(gridSize * gridSize, null);
    final List<PlacedWordModel> placed = <PlacedWordModel>[];

    for (var sortIndex = 0; sortIndex < sortedWords.length; sortIndex++) {
      final String word = sortedWords[sortIndex];
      final int originalIndex = response.words.indexWhere(
        (PuzzleWordModel w) =>
            isArabic ? w.word == word : w.word.toUpperCase() == word,
      );
      final PuzzleWordModel source = response.words[originalIndex];

      if (placed.isEmpty) {
        _placeFirstWord(
          grid: grid,
          gridSize: gridSize,
          word: word,
          source: source,
          colorIndex: sortIndex,
          clueIndex: originalIndex,
          placed: placed,
        );
        continue;
      }

      // Randomly decide whether to try intersection or standalone
      final bool tryIntersection =
          _random.nextDouble() < AiConfig.intersectionProbability;

      bool placedWord;
      if (tryIntersection) {
        placedWord = _placeIntersectingWord(
          grid: grid,
          gridSize: gridSize,
          word: word,
          source: source,
          colorIndex: sortIndex,
          clueIndex: originalIndex,
          placed: placed,
        );
        // If intersection fails, try standalone as fallback
        if (!placedWord) {
          placedWord = _placeStandaloneWord(
            grid: grid,
            gridSize: gridSize,
            word: word,
            source: source,
            colorIndex: sortIndex,
            clueIndex: originalIndex,
            placed: placed,
          );
        }
      } else {
        placedWord = _placeStandaloneWord(
          grid: grid,
          gridSize: gridSize,
          word: word,
          source: source,
          colorIndex: sortIndex,
          clueIndex: originalIndex,
          placed: placed,
        );
      }

      if (!placedWord) {
        throw FormatException('Failed to place word: $word');
      }
    }

    final List<String> letters = List<String>.generate(
      grid.length,
      (int index) => grid[index] ?? _randomLetter(isArabic: isArabic),
    );

    return PlacedPuzzleModel(
      gridSize: gridSize,
      gridLetters: letters,
      placedWords: placed,
    );
  }

  int _computeGridSize(List<String> words) {
    final int longest = words
        .map((String w) => w.length)
        .reduce((int a, int b) => a > b ? a : b);
    var size = longest + AiConfig.gridPaddingBeyondLongest;
    final int letterSum = words.fold<int>(
      0,
      (int sum, String w) => sum + w.length,
    );
    final int densityHint = sqrt(letterSum * 2.5).ceil();
    if (densityHint > size) {
      size = densityHint;
    }
    return size.clamp(AiConfig.minGridSize, AiConfig.maxGridSize);
  }

  void _placeFirstWord({
    required List<String?> grid,
    required int gridSize,
    required String word,
    required PuzzleWordModel source,
    required int colorIndex,
    required int clueIndex,
    required List<PlacedWordModel> placed,
  }) {
    final List<_Placement> candidates = <_Placement>[];
    for (final _Direction direction in _directions) {
      for (var row = 0; row < gridSize; row++) {
        for (var col = 0; col < gridSize; col++) {
          final List<int>? path = _pathForWord(
            word: word,
            gridSize: gridSize,
            startRow: row,
            startCol: col,
            direction: direction,
          );
          if (path != null && _cellsAreEmpty(grid, path)) {
            candidates.add(_Placement(path, direction));
          }
        }
      }
    }

    if (candidates.isEmpty) {
      throw FormatException('No slot for first word: $word');
    }

    final _Placement choice = candidates[_random.nextInt(candidates.length)];
    _writeWord(grid, word, choice.path);
    placed.add(
      PlacedWordModel(
        word: word,
        description: source.description,
        difficulty: source.difficulty,
        pathIndices: choice.path,
        colorIndex: colorIndex,
        clueIndex: clueIndex,
      ),
    );
  }

  bool _placeIntersectingWord({
    required List<String?> grid,
    required int gridSize,
    required String word,
    required PuzzleWordModel source,
    required int colorIndex,
    required int clueIndex,
    required List<PlacedWordModel> placed,
  }) {
    final List<List<int>> candidates = <List<int>>[];

    for (final PlacedWordModel existing in placed) {
      for (
        var pathIndex = 0;
        pathIndex < existing.pathIndices.length;
        pathIndex++
      ) {
        final int cellIndex = existing.pathIndices[pathIndex];
        final String existingLetter = grid[cellIndex]!;

        for (var charIndex = 0; charIndex < word.length; charIndex++) {
          if (word[charIndex] != existingLetter) {
            continue;
          }

          for (final _Direction direction in _directions) {
            final int startRow =
                (cellIndex ~/ gridSize) - (direction.dr * charIndex);
            final int startCol =
                (cellIndex % gridSize) - (direction.dc * charIndex);
            final List<int>? path = _pathForWord(
              word: word,
              gridSize: gridSize,
              startRow: startRow,
              startCol: startCol,
              direction: direction,
            );
            if (path == null) {
              continue;
            }
            if (_pathIntersectsExisting(path, grid) &&
                _pathMatchesWord(grid, word, path)) {
              candidates.add(path);
            }
          }
        }
      }
    }

    if (candidates.isEmpty) {
      return false;
    }

    final List<int> path = candidates[_random.nextInt(candidates.length)];
    _writeWord(grid, word, path);
    placed.add(
      PlacedWordModel(
        word: word,
        description: source.description,
        difficulty: source.difficulty,
        pathIndices: path,
        colorIndex: colorIndex,
        clueIndex: clueIndex,
      ),
    );
    return true;
  }

  bool _placeStandaloneWord({
    required List<String?> grid,
    required int gridSize,
    required String word,
    required PuzzleWordModel source,
    required int colorIndex,
    required int clueIndex,
    required List<PlacedWordModel> placed,
  }) {
    final List<_Placement> candidates = <_Placement>[];
    for (final _Direction direction in _directions) {
      for (var row = 0; row < gridSize; row++) {
        for (var col = 0; col < gridSize; col++) {
          final List<int>? path = _pathForWord(
            word: word,
            gridSize: gridSize,
            startRow: row,
            startCol: col,
            direction: direction,
          );
          if (path != null && _cellsAreEmpty(grid, path)) {
            candidates.add(_Placement(path, direction));
          }
        }
      }
    }

    if (candidates.isEmpty) {
      return false;
    }

    final _Placement choice = candidates[_random.nextInt(candidates.length)];
    _writeWord(grid, word, choice.path);
    placed.add(
      PlacedWordModel(
        word: word,
        description: source.description,
        difficulty: source.difficulty,
        pathIndices: choice.path,
        colorIndex: colorIndex,
        clueIndex: clueIndex,
      ),
    );
    return true;
  }

  List<int>? _pathForWord({
    required String word,
    required int gridSize,
    required int startRow,
    required int startCol,
    required _Direction direction,
  }) {
    final List<int> path = <int>[];
    for (var i = 0; i < word.length; i++) {
      final int row = startRow + direction.dr * i;
      final int col = startCol + direction.dc * i;
      if (row < 0 || col < 0 || row >= gridSize || col >= gridSize) {
        return null;
      }
      path.add(row * gridSize + col);
    }
    return path;
  }

  bool _cellsAreEmpty(List<String?> grid, List<int> path) {
    for (final int index in path) {
      if (grid[index] != null) {
        return false;
      }
    }
    return true;
  }

  bool _pathIntersectsExisting(List<int> path, List<String?> grid) {
    var hasOverlap = false;
    for (final int index in path) {
      if (grid[index] != null) {
        hasOverlap = true;
      } else if (hasOverlap) {
        // empty cell after overlap — still ok
      }
    }
    return hasOverlap;
  }

  bool _pathMatchesWord(List<String?> grid, String word, List<int> path) {
    for (var i = 0; i < word.length; i++) {
      final String? existing = grid[path[i]];
      if (existing != null && existing != word[i]) {
        return false;
      }
    }
    return true;
  }

  void _writeWord(List<String?> grid, String word, List<int> path) {
    for (var i = 0; i < word.length; i++) {
      grid[path[i]] = word[i];
    }
  }

  String _randomLetter({bool isArabic = false}) {
    final String source = isArabic
        ? AiConfig.arabicLetters
        : AiConfig.englishLetters;
    return source[_random.nextInt(source.length)];
  }
}

class _Direction {
  const _Direction(this.dr, this.dc);

  final int dr;
  final int dc;
}

class _Placement {
  const _Placement(this.path, this.direction);

  final List<int> path;
  final _Direction direction;
}
