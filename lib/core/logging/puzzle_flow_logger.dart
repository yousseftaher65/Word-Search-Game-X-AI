import 'app_logger.dart';

/// Logs the user-facing puzzle generation flow (home → loading → game).
class PuzzleFlowLogger {
  PuzzleFlowLogger(this._logger);

  final AppLogger _logger;

  static const String _tag = 'PuzzleFlow';

  void generatePressed({required String topic}) {
    _logger.info('Generate puzzle pressed topic="$topic"', tag: _tag);
  }

  void loadingStarted({required String topic}) {
    _logger.info('Loading screen started generation topic="$topic"', tag: _tag);
  }

  void loadingSucceeded({
    required String topic,
    required String category,
    required int wordCount,
  }) {
    _logger.info(
      'Loading finished — navigating to game topic="$topic" '
      'category="$category" words=$wordCount',
      tag: _tag,
    );
  }

  void loadingFailed({required String topic, required String message}) {
    _logger.warning(
      'Loading failed topic="$topic" message="$message"',
      tag: _tag,
    );
  }

  void repositoryMappedFailure({
    required String topic,
    required String failureType,
    Object? error,
    StackTrace? stackTrace,
  }) {
    _logger.warning(
      'Repository mapped $failureType for topic="$topic"',
      tag: _tag,
      error: error,
      stackTrace: stackTrace,
    );
  }
}
