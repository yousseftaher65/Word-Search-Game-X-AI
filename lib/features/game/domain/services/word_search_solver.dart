class WordSearchSolver {
  const WordSearchSolver();

  static const List<(int, int)> _directions = <(int, int)>[
    (0, 1),
    (0, -1),
    (1, 0),
    (-1, 0),
    (1, 1),
    (1, -1),
    (-1, 1),
    (-1, -1),
  ];

  List<int>? findWordPath({
    required List<String> grid,
    required int gridSize,
    required String word,
  }) {
    if (gridSize <= 0 || grid.length != gridSize * gridSize || word.isEmpty) {
      return null;
    }

    final String target = word.toUpperCase();
    for (var start = 0; start < grid.length; start++) {
      for (final (int, int) direction in _directions) {
        final List<int> path = <int>[];
        final int startRow = start ~/ gridSize;
        final int startColumn = start % gridSize;
        var matches = true;

        for (var offset = 0; offset < target.length; offset++) {
          final int row = startRow + direction.$1 * offset;
          final int column = startColumn + direction.$2 * offset;
          if (row < 0 || row >= gridSize || column < 0 || column >= gridSize) {
            matches = false;
            break;
          }

          final int index = row * gridSize + column;
          if (grid[index].toUpperCase() != target[offset]) {
            matches = false;
            break;
          }
          path.add(index);
        }

        if (matches) {
          return path;
        }
      }
    }
    return null;
  }
}
