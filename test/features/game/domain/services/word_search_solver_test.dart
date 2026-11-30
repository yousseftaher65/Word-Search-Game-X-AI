import 'package:flutter_test/flutter_test.dart';
import 'package:word_search_game_with_ai/features/game/domain/services/word_search_solver.dart';

void main() {
  const WordSearchSolver solver = WordSearchSolver();

  test('finds words in forward, reverse, and diagonal directions', () {
    const List<String> grid = <String>[
      'D',
      'A',
      'R',
      'T',
      'X',
      'X',
      'X',
      'X',
      'X',
      'X',
      'X',
      'X',
      'X',
      'X',
      'X',
      'X',
    ];

    expect(solver.findWordPath(grid: grid, gridSize: 4, word: 'DART'), <int>[
      0,
      1,
      2,
      3,
    ]);
    expect(solver.findWordPath(grid: grid, gridSize: 4, word: 'TRAD'), <int>[
      3,
      2,
      1,
      0,
    ]);
    expect(
      solver.findWordPath(
        grid: <String>['A', 'X', 'X', 'X', 'B', 'X', 'X', 'X', 'C'],
        gridSize: 3,
        word: 'ABC',
      ),
      <int>[0, 4, 8],
    );
  });

  test('returns null when the grid cannot contain the word', () {
    expect(
      solver.findWordPath(
        grid: <String>['A', 'B', 'C', 'D'],
        gridSize: 2,
        word: 'ABCDE',
      ),
      isNull,
    );
  });
}
