import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:word_search_game_with_ai/core/errors/failures.dart';
import 'package:word_search_game_with_ai/core/utils/app_strings.dart';
import 'package:word_search_game_with_ai/features/game/data/coordinator/puzzle_generation_coordinator.dart';
import 'package:word_search_game_with_ai/features/game/domain/entities/clue_entity.dart';
import 'package:word_search_game_with_ai/features/game/domain/entities/game_session_entity.dart';
import 'package:word_search_game_with_ai/features/loading/presentation/cubit/loading_cubit.dart';
import 'package:word_search_game_with_ai/features/loading/presentation/cubit/loading_state.dart';

class _MockCoordinator extends Mock implements PuzzleGenerationCoordinator {}

void main() {
  late _MockCoordinator coordinator;

  final GameSessionEntity session = GameSessionEntity(
    topic: 'Deep Sea Mysteries',
    category: 'Ocean Lore',
    gridSize: 8,
    gridLetters: List<String>.filled(64, 'A'),
    clues: <ClueEntity>[
      ClueEntity(
        word: 'FISH',
        description: 'A swimmer with fins.',
        letterCount: 4,
        difficulty: 1,
        pathIndices: <int>[0, 1, 2, 3],
      ),
    ],
    startingEnergy: 1250,
  );

  setUp(() {
    coordinator = _MockCoordinator();
    when(() => coordinator.phaseStream).thenAnswer(
      (_) => const Stream<PuzzleGenerationPhase>.empty(),
    );
    when(() => coordinator.phase).thenReturn(PuzzleGenerationPhase.idle);
  });

  blocTest<LoadingCubit, LoadingState>(
    'emits session when generation succeeds',
    build: () {
      when(() => coordinator.generate(topic: 'Deep Sea Mysteries')).thenAnswer(
        (_) async => Right(session),
      );
      return LoadingCubit(coordinator);
    },
    act: (LoadingCubit cubit) =>
        cubit.generatePuzzle(topic: 'Deep Sea Mysteries'),
    expect: () => <dynamic>[
      isA<LoadingState>()
          .having((LoadingState state) => state.isLoading, 'isLoading', true),
      isA<LoadingState>()
          .having((LoadingState state) => state.isLoading, 'isLoading', false)
          .having(
            (LoadingState state) => state.session?.topic,
            'topic',
            session.topic,
          ),
    ],
  );

  blocTest<LoadingCubit, LoadingState>(
    'emits error message when generation fails',
    build: () {
      when(() => coordinator.generate(topic: 'Deep Sea Mysteries')).thenAnswer(
        (_) async => const Left(AIFailure(AppStrings.errorAiTimeout)),
      );
      return LoadingCubit(coordinator);
    },
    act: (LoadingCubit cubit) =>
        cubit.generatePuzzle(topic: 'Deep Sea Mysteries'),
    expect: () => <dynamic>[
      isA<LoadingState>()
          .having((LoadingState state) => state.isLoading, 'isLoading', true),
      isA<LoadingState>().having(
        (LoadingState state) => state.errorMessage,
        'errorMessage',
        AppStrings.errorAiTimeout,
      ),
    ],
  );
}
