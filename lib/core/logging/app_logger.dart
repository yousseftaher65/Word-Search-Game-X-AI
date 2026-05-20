import 'package:flutter/foundation.dart';
import 'package:logger/logger.dart';

/// App-wide logger. Verbose output is enabled in debug builds only.
class AppLogger {
  AppLogger({Logger? logger})
      : _logger = logger ??
            Logger(
              level: kDebugMode ? Level.debug : Level.warning,
              printer: PrettyPrinter(
                methodCount: 0,
                errorMethodCount: 5,
                lineLength: 100,
                colors: true,
                printEmojis: false,
              ),
            );

  final Logger _logger;

  void debug(String message, {String? tag}) {
    _logger.d(_format(message, tag));
  }

  void info(String message, {String? tag}) {
    _logger.i(_format(message, tag));
  }

  void warning(
    String message, {
    String? tag,
    Object? error,
    StackTrace? stackTrace,
  }) {
    _logger.w(
      _format(message, tag),
      error: error,
      stackTrace: stackTrace,
    );
  }

  void error(
    String message, {
    String? tag,
    Object? error,
    StackTrace? stackTrace,
  }) {
    _logger.e(
      _format(message, tag),
      error: error,
      stackTrace: stackTrace,
    );
  }

  String _format(String message, String? tag) {
    if (tag == null || tag.isEmpty) {
      return message;
    }
    return '[$tag] $message';
  }
}
