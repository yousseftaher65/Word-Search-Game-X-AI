import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/logging/puzzle_flow_logger.dart';
import '../../../game/data/coordinator/puzzle_generation_coordinator.dart';
import 'loading_state.dart';

class LoadingCubit extends Cubit<LoadingState> {
  LoadingCubit(
    this._coordinator, {
    PuzzleFlowLogger? flowLogger,
  })  : _flowLogger = flowLogger,
        super(const LoadingState());

  final PuzzleGenerationCoordinator _coordinator;
  final PuzzleFlowLogger? _flowLogger;
  Timer? _elapsedTimer;
  StreamSubscription<PuzzleGenerationPhase>? _phaseSubscription;

  Future<void> generatePuzzle({
    required String topic,
    bool isQuickReplay = false,
  }) async {
    _flowLogger?.loadingStarted(topic: topic);
    _elapsedTimer?.cancel();
    _phaseSubscription?.cancel();

    emit(
      LoadingState(
        isLoading: true,
        isQuickReplay: isQuickReplay,
        phase: PuzzleGenerationPhase.requesting,
      ).copyWith(clearSession: true, clearErrorMessage: true),
    );

    _elapsedTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (isClosed) {
        return;
      }
      emit(state.copyWith(elapsedSeconds: state.elapsedSeconds + 1));
    });

    _phaseSubscription = _coordinator.phaseStream.listen((phase) {
      if (!isClosed) {
        emit(state.copyWith(phase: phase));
      }
    });

    final result = await _coordinator.generate(topic: topic);

    if (isClosed) {
      return;
    }

    result.fold(
      (failure) {
        _flowLogger?.loadingFailed(topic: topic, message: failure.message);
        emit(
          LoadingState(
            isLoading: false,
            errorMessage: failure.message,
            phase: PuzzleGenerationPhase.failed,
            elapsedSeconds: state.elapsedSeconds,
            isQuickReplay: isQuickReplay,
          ),
        );
      },
      (session) {
        _flowLogger?.loadingSucceeded(
          topic: topic,
          category: session.category,
          wordCount: session.clues.length,
        );
        emit(
          LoadingState(
            isLoading: false,
            session: session,
            phase: PuzzleGenerationPhase.ready,
            elapsedSeconds: state.elapsedSeconds,
            isQuickReplay: isQuickReplay,
          ),
        );
      },
    );
  }

  void cancel() {
    _coordinator.cancel();
    _elapsedTimer?.cancel();
    _phaseSubscription?.cancel();
  }

  @override
  Future<void> close() {
    _elapsedTimer?.cancel();
    _phaseSubscription?.cancel();
    return super.close();
  }
}
