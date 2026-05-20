import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/game_session_entity.dart';

abstract class IGameRepository {
  Future<Either<Failure, GameSessionEntity>> getInitialSession({
    required String topic,
  });
}
