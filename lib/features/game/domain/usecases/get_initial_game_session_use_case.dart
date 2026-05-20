import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/use_case.dart';
import '../entities/game_session_entity.dart';
import '../repositories/i_game_repository.dart';

class GetInitialGameSessionUseCase
    implements UseCase<GameSessionEntity, GetInitialGameSessionParams> {
  GetInitialGameSessionUseCase(this._repository);

  final IGameRepository _repository;

  @override
  Future<Either<Failure, GameSessionEntity>> call(
    GetInitialGameSessionParams params,
  ) {
    return _repository.getInitialSession(topic: params.topic);
  }
}

class GetInitialGameSessionParams {
  const GetInitialGameSessionParams({required this.topic});

  final String topic;
}
