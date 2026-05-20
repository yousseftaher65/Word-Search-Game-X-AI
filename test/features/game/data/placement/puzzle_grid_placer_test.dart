import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:word_search_game_with_ai/features/game/data/models/puzzle_response_model.dart';
import 'package:word_search_game_with_ai/features/game/data/placement/puzzle_grid_placer.dart';

void main() {
  const PuzzleResponseModel response = PuzzleResponseModel(
    category: 'Ocean Life',
    words: <PuzzleWordModel>[
      PuzzleWordModel(
        word: 'WHALE',
        description: 'Large marine mammal.',
        difficulty: 2,
      ),
      PuzzleWordModel(
        word: 'CORAL',
        description: 'Reef-building organism.',
        difficulty: 1,
      ),
      PuzzleWordModel(
        word: 'TIDES',
        description: 'Rhythmic sea level shifts.',
        difficulty: 2,
      ),
      PuzzleWordModel(
        word: 'REEFS',
        description: 'Underwater ridge structures.',
        difficulty: 3,
      ),
    ],
  );

  test('grid size is at least longest word plus padding', () {
    final placed = PuzzleGridPlacer(random: Random(7)).place(response);

    expect(placed.gridSize, greaterThanOrEqualTo(7));
    expect(placed.gridLetters.length, placed.gridSize * placed.gridSize);
  });

  test('placed words share letters at intersections when possible', () {
    final placed = PuzzleGridPlacer(random: Random(11)).place(response);

    for (final placedWord in placed.placedWords) {
      final String word = placedWord.word;
      for (var i = 0; i < word.length; i++) {
        expect(
          placed.gridLetters[placedWord.pathIndices[i]],
          word[i],
        );
      }
    }
  });
}
