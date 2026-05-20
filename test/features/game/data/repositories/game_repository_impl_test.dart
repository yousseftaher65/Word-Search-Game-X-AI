import 'dart:async';
import 'dart:math';

import 'package:dartz/dartz.dart';
import 'package:firebase_ai/firebase_ai.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:word_search_game_with_ai/core/errors/failures.dart';
import 'package:word_search_game_with_ai/core/utils/app_strings.dart';
import 'package:word_search_game_with_ai/features/game/data/datasource/ai_puzzle_data_source.dart';
import 'package:word_search_game_with_ai/features/game/data/models/puzzle_response_model.dart';
import 'package:word_search_game_with_ai/features/game/data/placement/puzzle_grid_placer.dart';
import 'package:word_search_game_with_ai/features/game/data/repositories/game_repository_impl.dart';
import 'package:word_search_game_with_ai/features/game/domain/entities/game_session_entity.dart';

class _MockAiPuzzleDataSource extends Mock implements AiPuzzleDataSource {}

void main() {
  late _MockAiPuzzleDataSource dataSource;
  late GameRepositoryImpl repository;

  const PuzzleResponseModel puzzle = PuzzleResponseModel(
    category: 'Science',
    words: <PuzzleWordModel>[
      PuzzleWordModel(
        word: 'ATOM',
        description: 'Tiny building block.',
        difficulty: 1,
      ),
      PuzzleWordModel(
        word: 'IONS',
        description: 'Charged particles.',
        difficulty: 2,
      ),
      PuzzleWordModel(
        word: 'WAVE',
        description: 'Energy propagation.',
        difficulty: 2,
      ),
      PuzzleWordModel(
        word: 'LASER',
        description: 'Coherent light beam.',
        difficulty: 3,
      ),
    ],
  );

  setUp(() {
    dataSource = _MockAiPuzzleDataSource();
    repository = GameRepositoryImpl(
      dataSource,
      placer: PuzzleGridPlacer(random: Random(3)),
    );
  });

  test('returns a right when AI datasource succeeds', () async {
    when(
      () => dataSource.generatePuzzle(topic: 'Quantum Physics'),
    ).thenAnswer((_) async => puzzle);

    final result = await repository.getInitialSession(
      topic: 'Quantum Physics',
    );

    expect(result.isRight(), isTrue);
    result.fold(
      (_) => fail('expected success'),
      (GameSessionEntity session) {
        expect(session.topic, 'Quantum Physics');
        expect(session.category, 'Science');
        expect(session.clues.length, 4);
        expect(session.gridLetters, isNotEmpty);
      },
    );
  });

  test('returns AI failure on timeout', () async {
    when(
      () => dataSource.generatePuzzle(topic: 'Quantum Physics'),
    ).thenThrow(TimeoutException('slow'));

    final result = await repository.getInitialSession(
      topic: 'Quantum Physics',
    );

    expect(
      result,
      const Left<Failure, GameSessionEntity>(
        AIFailure(AppStrings.errorAiTimeout),
      ),
    );
  });

  test('returns parse failure on invalid payload', () async {
    when(
      () => dataSource.generatePuzzle(topic: 'Quantum Physics'),
    ).thenThrow(const FormatException('bad json'));

    final result = await repository.getInitialSession(
      topic: 'Quantum Physics',
    );

    expect(
      result,
      const Left<Failure, GameSessionEntity>(
        ParseFailure(AppStrings.errorInvalidGrid),
      ),
    );
  });

  test('returns AI failure on FirebaseAIException', () async {
    when(
      () => dataSource.generatePuzzle(topic: 'Quantum Physics'),
    ).thenThrow(FirebaseAIException('quota exceeded'));

    final result = await repository.getInitialSession(
      topic: 'Quantum Physics',
    );

    expect(
      result,
      const Left<Failure, GameSessionEntity>(
        AIFailure(AppStrings.errorAiGeneration),
      ),
    );
  });
}
