import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:firebase_ai/firebase_ai.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/logging/puzzle_flow_logger.dart';
import '../../../../core/utils/app_strings.dart';
import '../../domain/entities/game_session_entity.dart';
import '../../domain/repositories/i_game_repository.dart';
import '../datasource/ai_puzzle_data_source.dart';
import '../placement/puzzle_grid_placer.dart';

class GameRepositoryImpl implements IGameRepository {
  GameRepositoryImpl(
    this._aiDataSource, {
    PuzzleFlowLogger? flowLogger,
    PuzzleGridPlacer? placer,
  })  : _flowLogger = flowLogger,
        _placer = placer ?? PuzzleGridPlacer();

  final AiPuzzleDataSource _aiDataSource;
  final PuzzleFlowLogger? _flowLogger;
  final PuzzleGridPlacer _placer;

  @override
  Future<Either<Failure, GameSessionEntity>> getInitialSession({
    required String topic,
  }) async {
    try {
      final session = await _aiDataSource
          .generatePuzzle(topic: topic)
          .then(
            (model) => model.toGameSession(
              topic: topic,
              placer: _placer,
            ),
          );
      return Right(session);
    } on TimeoutException catch (error, stackTrace) {
      _flowLogger?.repositoryMappedFailure(
        topic: topic,
        failureType: 'AIFailure/timeout',
        error: error,
        stackTrace: stackTrace,
      );
      return const Left(AIFailure(AppStrings.errorAiTimeout));
    } on FirebaseAIException catch (error, stackTrace) {
      _flowLogger?.repositoryMappedFailure(
        topic: topic,
        failureType: 'AIFailure/firebase',
        error: error,
        stackTrace: stackTrace,
      );
      return const Left(AIFailure(AppStrings.errorAiGeneration));
    } on FormatException catch (error, stackTrace) {
      _flowLogger?.repositoryMappedFailure(
        topic: topic,
        failureType: 'ParseFailure',
        error: error,
        stackTrace: stackTrace,
      );
      return const Left(ParseFailure(AppStrings.errorInvalidGrid));
    } catch (error, stackTrace) {
      _flowLogger?.repositoryMappedFailure(
        topic: topic,
        failureType: 'UnknownFailure',
        error: error,
        stackTrace: stackTrace,
      );
      return const Left(UnknownFailure(AppStrings.errorUnknown));
    }
  }
}
