import 'dart:async';
import 'dart:convert';

import 'package:firebase_ai/firebase_ai.dart';
import 'package:flutter/foundation.dart';

import '../../../../core/config/ai_config.dart';
import '../../../../core/logging/app_logger.dart';
import '../logging/ai_puzzle_generation_observer.dart';
import '../models/puzzle_response_model.dart';
import '../prompts/ai_prompt_builder.dart';
import '../schema/puzzle_response_schema.dart';

/// Remote data source that calls Firebase AI with structured JSON output.
class AiPuzzleDataSource {
  AiPuzzleDataSource({
    GenerativeModel? model,
    Duration timeout = AiConfig.requestTimeout,
    int maxTransientAttempts = AiConfig.maxTransientAttempts,
    AppLogger? logger,
    List<AiPuzzleGenerationObserver>? observers,
  })  : _model = model ?? _defaultModel(),
        _timeout = timeout,
        _maxTransientAttempts = maxTransientAttempts,
        _logger = logger ?? AppLogger(),
        _observers = observers ?? <AiPuzzleGenerationObserver>[];

  final GenerativeModel _model;
  final Duration _timeout;
  final int _maxTransientAttempts;
  final AppLogger _logger;
  final List<AiPuzzleGenerationObserver> _observers;

  static const String _tag = 'AiPuzzle';

  static GenerativeModel _defaultModel() {
    return FirebaseAI.googleAI().generativeModel(
      model: AiConfig.modelName,
    );
  }

  Future<PuzzleResponseModel> generatePuzzle({required String topic}) async {
    Object? lastError;
    StackTrace? lastStackTrace;

    for (var attempt = 0; attempt < _maxTransientAttempts; attempt++) {
      final Stopwatch stopwatch = Stopwatch()..start();
      _notifyStarted(topic: topic, attempt: attempt);

      try {
        final PuzzleResponseModel puzzle =
            await _requestPuzzle(topic).timeout(_timeout);
        stopwatch.stop();
        _notifySucceeded(
          topic: topic,
          elapsed: stopwatch.elapsed,
          wordCount: puzzle.words.length,
        );
        return puzzle;
      } on FormatException catch (error, stackTrace) {
        stopwatch.stop();
        _notifyFailed(
          topic: topic,
          attempt: attempt,
          elapsed: stopwatch.elapsed,
          error: error,
          stackTrace: stackTrace,
        );
        rethrow;
      } on TimeoutException catch (error, stackTrace) {
        lastError = error;
        lastStackTrace = stackTrace;
        stopwatch.stop();
        _notifyFailed(
          topic: topic,
          attempt: attempt,
          elapsed: stopwatch.elapsed,
          error: error,
          stackTrace: stackTrace,
        );
      } on FirebaseAIException catch (error, stackTrace) {
        lastError = error;
        lastStackTrace = stackTrace;
        stopwatch.stop();
        _notifyFailed(
          topic: topic,
          attempt: attempt,
          elapsed: stopwatch.elapsed,
          error: error,
          stackTrace: stackTrace,
        );
      }
    }

    _logger.error(
      'All $_maxTransientAttempts generation attempts failed for topic="$topic"',
      tag: _tag,
      error: lastError,
      stackTrace: lastStackTrace,
    );
    throw lastError ?? const FormatException('Puzzle generation failed');
  }

  Future<PuzzleResponseModel> _requestPuzzle(String topic) async {
    final String prompt = AiPromptBuilder.buildUserPrompt(topic: topic);

    if (kDebugMode) {
      _logger.debug(
        'Request model=${AiConfig.modelName} mime=application/json '
        'promptChars=${prompt.length}',
        tag: _tag,
      );
      _logger.debug('Prompt:\n$prompt', tag: _tag);
    } else {
      _logger.debug(
        'Request model=${AiConfig.modelName} topic="$topic"',
        tag: _tag,
      );
    }

    final GenerateContentResponse response = await _model.generateContent(
      <Content>[Content.text(prompt)],
      generationConfig: GenerationConfig(
        responseMimeType: 'application/json',
        responseSchema: PuzzleResponseSchema.definition,
      ),
    );

    final String? rawText = response.text;
    if (rawText == null || rawText.trim().isEmpty) {
      throw const FormatException('Empty AI response');
    }

    if (kDebugMode) {
      final String preview = rawText.length > 600
          ? '${rawText.substring(0, 600)}…'
          : rawText;
      _logger.debug('Raw JSON response:\n$preview', tag: _tag);
    } else {
      _logger.debug(
        'Response received (${rawText.length} chars)',
        tag: _tag,
      );
    }

    final Object? decoded = jsonDecode(rawText);
    if (decoded is! Map<String, dynamic>) {
      throw const FormatException('AI response is not a JSON object');
    }

    final PuzzleResponseModel model = PuzzleResponseModel.fromJson(decoded);
    model.validate();

    _logger.debug(
      'Parsed puzzle category="${model.category}" words=${model.words.length}',
      tag: _tag,
    );

    return model;
  }

  void _notifyStarted({required String topic, required int attempt}) {
    for (final AiPuzzleGenerationObserver observer in _observers) {
      observer.onStarted(topic: topic, attempt: attempt);
    }
  }

  void _notifySucceeded({
    required String topic,
    required Duration elapsed,
    required int wordCount,
  }) {
    for (final AiPuzzleGenerationObserver observer in _observers) {
      observer.onSucceeded(
        topic: topic,
        elapsed: elapsed,
        wordCount: wordCount,
      );
    }
  }

  void _notifyFailed({
    required String topic,
    required int attempt,
    required Duration elapsed,
    required Object error,
    StackTrace? stackTrace,
  }) {
    for (final AiPuzzleGenerationObserver observer in _observers) {
      observer.onFailed(
        topic: topic,
        attempt: attempt,
        elapsed: elapsed,
        error: error,
        stackTrace: stackTrace,
      );
    }
  }
}
