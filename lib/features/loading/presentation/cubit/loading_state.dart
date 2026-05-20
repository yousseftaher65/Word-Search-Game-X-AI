import '../../../game/data/coordinator/puzzle_generation_coordinator.dart';
import '../../../game/domain/entities/game_session_entity.dart';

class LoadingState {
  const LoadingState({
    this.isLoading = true,
    this.session,
    this.errorMessage,
    this.phase = PuzzleGenerationPhase.requesting,
    this.elapsedSeconds = 0,
    this.isQuickReplay = false,
  });

  final bool isLoading;
  final GameSessionEntity? session;
  final String? errorMessage;
  final PuzzleGenerationPhase phase;
  final int elapsedSeconds;
  final bool isQuickReplay;

  double get progressFraction {
    switch (phase) {
      case PuzzleGenerationPhase.idle:
        return 0;
      case PuzzleGenerationPhase.requesting:
        return 0.35;
      case PuzzleGenerationPhase.parsing:
        return 0.65;
      case PuzzleGenerationPhase.placing:
        return 0.9;
      case PuzzleGenerationPhase.ready:
        return 1;
      case PuzzleGenerationPhase.failed:
        return 0;
    }
  }

  LoadingState copyWith({
    bool? isLoading,
    GameSessionEntity? session,
    String? errorMessage,
    PuzzleGenerationPhase? phase,
    int? elapsedSeconds,
    bool? isQuickReplay,
    bool clearSession = false,
    bool clearErrorMessage = false,
  }) {
    return LoadingState(
      isLoading: isLoading ?? this.isLoading,
      session: clearSession ? null : session ?? this.session,
      errorMessage:
          clearErrorMessage ? null : errorMessage ?? this.errorMessage,
      phase: phase ?? this.phase,
      elapsedSeconds: elapsedSeconds ?? this.elapsedSeconds,
      isQuickReplay: isQuickReplay ?? this.isQuickReplay,
    );
  }
}
