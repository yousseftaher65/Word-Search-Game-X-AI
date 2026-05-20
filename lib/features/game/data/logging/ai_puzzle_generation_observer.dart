import '../../../../core/logging/app_logger.dart';

/// Lifecycle hooks for AI puzzle generation (interceptor-style, no Dio).
abstract class AiPuzzleGenerationObserver {
  void onStarted({required String topic, required int attempt});
  void onSucceeded({
    required String topic,
    required Duration elapsed,
    required int wordCount,
  });
  void onFailed({
    required String topic,
    required int attempt,
    required Duration elapsed,
    required Object error,
    StackTrace? stackTrace,
  });
}

/// Logs AI generation events through [AppLogger].
class LoggingAiPuzzleGenerationObserver implements AiPuzzleGenerationObserver {
  LoggingAiPuzzleGenerationObserver(this._logger);

  final AppLogger _logger;

  static const String _tag = 'AiPuzzle';

  @override
  void onStarted({required String topic, required int attempt}) {
    _logger.info(
      'Generation started (attempt ${attempt + 1}) topic="$topic"',
      tag: _tag,
    );
  }

  @override
  void onSucceeded({
    required String topic,
    required Duration elapsed,
    required int wordCount,
  }) {
    _logger.info(
      'Generation succeeded in ${elapsed.inMilliseconds}ms '
      'topic="$topic" words=$wordCount',
      tag: _tag,
    );
  }

  @override
  void onFailed({
    required String topic,
    required int attempt,
    required Duration elapsed,
    required Object error,
    StackTrace? stackTrace,
  }) {
    _logger.warning(
      'Generation failed (attempt ${attempt + 1}) after '
      '${elapsed.inMilliseconds}ms topic="$topic" — $error',
      tag: _tag,
      error: error,
      stackTrace: stackTrace,
    );
  }
}
