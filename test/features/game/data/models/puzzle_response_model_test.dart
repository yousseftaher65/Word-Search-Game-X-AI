import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:word_search_game_with_ai/features/game/data/models/puzzle_response_model.dart';
import 'package:word_search_game_with_ai/features/game/data/placement/puzzle_grid_placer.dart';

void main() {
  final Map<String, dynamic> validJson = <String, dynamic>{
    'category': 'Cyberpunk Literature',
    'words': <Map<String, dynamic>>[
      <String, dynamic>{
        'word': 'code',
        'description': 'Instructions a computer executes.',
        'difficulty': 2,
      },
      <String, dynamic>{
        'word': 'neon',
        'description': 'Bright gas-discharge glow.',
        'difficulty': 1,
      },
      <String, dynamic>{
        'word': 'grid',
        'description': 'A network of crossing lines.',
        'difficulty': 1,
      },
      <String, dynamic>{
        'word': 'hack',
        'description': 'Clever or illicit computer trick.',
        'difficulty': 3,
      },
    ],
  };

  test('fromJson maps words-only payload', () {
    final PuzzleResponseModel model = PuzzleResponseModel.fromJson(validJson);

    expect(model.category, 'Cyberpunk Literature');
    expect(model.words.length, 4);
    expect(model.words.first.word, 'CODE');
  });

  test('validate rejects too few words', () {
    final PuzzleResponseModel model = PuzzleResponseModel.fromJson(
      <String, dynamic>{
        'category': 'Test',
        'words': <Map<String, dynamic>>[
          <String, dynamic>{
            'word': 'test',
            'description': 'A check.',
            'difficulty': 1,
          },
        ],
      },
    );

    expect(() => model.validate(), throwsFormatException);
  });

  test('toGameSession builds grid via placer', () {
    final PuzzleResponseModel model = PuzzleResponseModel.fromJson(validJson)
      ..validate();

    final session = model.toGameSession(
      topic: 'Cyberpunk',
      placer: PuzzleGridPlacer(random: Random(42)),
    );

    expect(session.topic, 'Cyberpunk');
    expect(session.gridSize, greaterThanOrEqualTo(6));
    expect(session.gridLetters.length, session.gridSize * session.gridSize);
    expect(session.clues.length, 4);
    expect(session.clues.first.pathIndices, isNotEmpty);
  });
}
