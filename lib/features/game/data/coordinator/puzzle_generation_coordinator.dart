import 'dart:async';

import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../../domain/entities/game_session_entity.dart';
import '../../domain/repositories/i_game_repository.dart';
import '../cache/puzzle_session_cache.dart';

enum PuzzleGenerationPhase {
  idle,
  requesting,
  parsing,
  placing,
  ready,
  failed,
}

/// Dedupes in-flight puzzle generation and exposes loading phases.
class PuzzleGenerationCoordinator {
  PuzzleGenerationCoordinator(
    this._repository,
    this._cache,
  );

  final IGameRepository _repository;
  final PuzzleSessionCache _cache;

  String? _inFlightTopic;
  Future<Either<Failure, GameSessionEntity>>? _inFlight;
  PuzzleGenerationPhase _phase = PuzzleGenerationPhase.idle;
  final StreamController<PuzzleGenerationPhase> _phaseController =
      StreamController<PuzzleGenerationPhase>.broadcast();

  PuzzleGenerationPhase get phase => _phase;
  Stream<PuzzleGenerationPhase> get phaseStream => _phaseController.stream;

  String? get inFlightTopic => _inFlightTopic;

  void warmUp() {}

  Future<Either<Failure, GameSessionEntity>> generate({
    required String topic,
    bool forceRefresh = false,
  }) {
    if (!forceRefresh) {
      final GameSessionEntity? cached = _cache.get(topic);
      if (cached != null) {
        _setPhase(PuzzleGenerationPhase.ready);
        return Future<Either<Failure, GameSessionEntity>>.value(Right(cached));
      }
    }

    if (_inFlight != null && _inFlightTopic == topic) {
      return _inFlight!;
    }

    _inFlightTopic = topic;
    _setPhase(PuzzleGenerationPhase.requesting);

    _inFlight = _runGeneration(topic).whenComplete(() {
      _inFlight = null;
      _inFlightTopic = null;
    });

    return _inFlight!;
  }

  void prefetch({required String topic}) {
    if (_inFlightTopic == topic && _inFlight != null) {
      return;
    }
    if (_cache.get(topic) != null) {
      return;
    }
    unawaited(generate(topic: topic, forceRefresh: true));
  }

  void cancel() {
    _inFlight = null;
    _inFlightTopic = null;
    _setPhase(PuzzleGenerationPhase.idle);
  }

  Future<Either<Failure, GameSessionEntity>> _runGeneration(String topic) async {
    _setPhase(PuzzleGenerationPhase.requesting);

    final Either<Failure, GameSessionEntity> result =
        await _repository.getInitialSession(topic: topic);

    return result.fold(
      (Failure failure) {
        _setPhase(PuzzleGenerationPhase.failed);
        return Left(failure);
      },
      (GameSessionEntity session) {
        _setPhase(PuzzleGenerationPhase.placing);
        _cache.put(topic, session);
        _setPhase(PuzzleGenerationPhase.ready);
        return Right(session);
      },
    );
  }

  void _setPhase(PuzzleGenerationPhase next) {
    _phase = next;
    if (!_phaseController.isClosed) {
      _phaseController.add(next);
    }
  }

  void dispose() {
    _phaseController.close();
  }
}
