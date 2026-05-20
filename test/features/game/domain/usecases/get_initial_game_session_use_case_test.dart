import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:word_search_game_with_ai/core/errors/failures.dart';
import 'package:word_search_game_with_ai/features/game/domain/entities/clue_entity.dart';
import 'package:word_search_game_with_ai/features/game/domain/entities/game_session_entity.dart';
import 'package:word_search_game_with_ai/features/game/domain/repositories/i_game_repository.dart';
import 'package:word_search_game_with_ai/features/game/domain/usecases/get_initial_game_session_use_case.dart';

class _MockGameRepository extends Mock implements IGameRepository {}

void main() {
  late _MockGameRepository repository;
  late GetInitialGameSessionUseCase useCase;

  const GameSessionEntity session = GameSessionEntity(
    topic: 'Quantum Physics',
    category: 'Science',
    gridSize: 4,
    gridLetters: <String>['Q', 'U', 'A', 'N'],
    clues: <ClueEntity>[],
    startingEnergy: 1200,
  );

  setUp(() {
    repository = _MockGameRepository();
    useCase = GetInitialGameSessionUseCase(repository);
  });

  test('returns a game session from the repository', () async {
    when(
      () => repository.getInitialSession(topic: 'Quantum Physics'),
    ).thenAnswer((_) async => const Right(session));

    final result = await useCase(
      const GetInitialGameSessionParams(topic: 'Quantum Physics'),
    );

    expect(result, const Right<Failure, GameSessionEntity>(session));
    verify(() => repository.getInitialSession(topic: 'Quantum Physics'))
        .called(1);
  });
}
