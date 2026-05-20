import '../../game/domain/entities/game_session_entity.dart';

class LoadingRouteArgs {
  const LoadingRouteArgs({
    required this.topic,
    this.session,
    this.isQuickReplay = false,
  });

  final String topic;
  final GameSessionEntity? session;
  final bool isQuickReplay;
}
