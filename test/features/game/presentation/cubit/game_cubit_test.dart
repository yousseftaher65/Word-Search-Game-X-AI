import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:word_search_game_with_ai/features/game/domain/entities/clue_entity.dart';
import 'package:word_search_game_with_ai/features/game/domain/entities/game_session_entity.dart';
import 'package:word_search_game_with_ai/features/game/domain/usecases/get_initial_game_session_use_case.dart';
import 'package:word_search_game_with_ai/features/game/presentation/cubit/game_cubit.dart';
import 'package:word_search_game_with_ai/features/game/presentation/cubit/game_state.dart';

class _MockGetInitialGameSessionUseCase extends Mock
    implements GetInitialGameSessionUseCase {}

void main() {
  late _MockGetInitialGameSessionUseCase useCase;

  const GameSessionEntity session = GameSessionEntity(
    topic: 'Software Development',
    category: 'Software Development',
    gridSize: 4,
    gridLetters: <String>[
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
    ],
    clues: <ClueEntity>[
      ClueEntity(
        word: 'DART',
        description: 'A client-optimized programming language.',
        letterCount: 4,
        difficulty: 1,
        pathIndices: <int>[0, 1, 2, 3],
        colorIndex: 0,
        clueIndex: 0,
      ),
    ],
    startingEnergy: 1250,
  );

  setUpAll(() {
    registerFallbackValue(
      const GetInitialGameSessionParams(topic: 'fallback'),
    );
  });

  setUp(() {
    useCase = _MockGetInitialGameSessionUseCase();
    when(
      () => useCase(any()),
    ).thenAnswer((_) async => const Right(session));
  });

  blocTest<GameCubit, GameState>(
    'emits loading then ready state when game loads',
    build: () => GameCubit(useCase),
    act: (GameCubit cubit) => cubit.loadGame(topic: session.topic),
    expect: () => <Matcher>[
      isA<GameState>().having((GameState state) => state.isLoading, 'isLoading', true),
      isA<GameState>()
          .having((GameState state) => state.isLoading, 'isLoading', false)
          .having((GameState state) => state.cells.length, 'cellCount', 16)
          .having((GameState state) => state.category, 'category', session.category),
    ],
  );

  test('marks a found word after a valid drag selection', () async {
    final GameCubit cubit = GameCubit(useCase);
    await cubit.loadGame(topic: session.topic);

    cubit.startSelection(0);
    cubit.updateSelection(3);
    cubit.submitSelection();

    expect(cubit.state.foundWords, contains('DART'));
    expect(cubit.state.lastFoundWord, 'DART');
    expect(cubit.state.clues.first.isFound, isTrue);

    await cubit.close();
  });

  test('solves all generated words and marks their grid paths', () async {
    final GameCubit cubit = GameCubit(useCase);
    await cubit.loadGame(topic: session.topic);

    expect(cubit.solvePuzzle(), isTrue);

    expect(cubit.state.isCompleted, isTrue);
    expect(cubit.state.foundWords, contains('DART'));
    expect(cubit.state.clues.single.isFound, isTrue);
    expect(cubit.state.cells.take(4).every((cell) => cell.isMatched), isTrue);

    await cubit.close();
  });

  test('does not complete a puzzle when a target word is missing', () async {
    final GameCubit cubit = GameCubit(useCase);
    cubit.loadSession(
      const GameSessionEntity(
        topic: 'Broken puzzle',
        category: 'Test',
        gridSize: 2,
        gridLetters: <String>['A', 'B', 'C', 'D'],
        clues: <ClueEntity>[
          ClueEntity(
            word: 'MISSING',
            description: 'Not in the grid.',
            letterCount: 7,
          ),
        ],
        startingEnergy: 0,
      ),
    );

    expect(cubit.solvePuzzle(), isFalse);
    expect(cubit.state.isCompleted, isFalse);
    expect(cubit.state.clues.single.isFound, isFalse);

    await cubit.close();
  });
}
