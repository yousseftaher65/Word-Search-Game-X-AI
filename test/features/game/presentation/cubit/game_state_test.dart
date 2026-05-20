import 'package:flutter_test/flutter_test.dart';
import 'package:word_search_game_with_ai/features/game/domain/entities/clue_entity.dart';
import 'package:word_search_game_with_ai/features/game/presentation/cubit/game_state.dart';

void main() {
  test('displayClues lists unsolved before solved', () {
    const GameState state = GameState(
      clues: <ClueEntity>[
        ClueEntity(
          word: 'ALPHA',
          description: 'First',
          letterCount: 5,
          isFound: true,
          clueIndex: 0,
        ),
        ClueEntity(
          word: 'BETA',
          description: 'Second',
          letterCount: 4,
          clueIndex: 1,
        ),
        ClueEntity(
          word: 'GAMMA',
          description: 'Third',
          letterCount: 5,
          isFound: true,
          clueIndex: 2,
        ),
      ],
    );

    final List<ClueEntity> display = state.displayClues;

    expect(display[0].word, 'BETA');
    expect(display[1].word, 'ALPHA');
    expect(display[2].word, 'GAMMA');
  });
}
