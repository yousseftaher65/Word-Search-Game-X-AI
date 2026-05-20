import 'package:firebase_ai/firebase_ai.dart';

/// OpenAPI-style schema for structured puzzle JSON from Gemini.
abstract final class PuzzleResponseSchema {
  static Schema get definition => Schema.object(
        properties: <String, Schema>{
          'category': Schema.string(
            description: 'Short thematic category title for the puzzle.',
          ),
          'words': Schema.array(
            description: 'Hidden words with clue descriptions.',
            items: Schema.object(
              properties: <String, Schema>{
                'word': Schema.string(
                  description: 'Uppercase answer word, A-Z only.',
                ),
                'description': Schema.string(
                  description:
                      'Clue text that hints at the word without naming it.',
                ),
                'difficulty': Schema.integer(
                  description: 'Difficulty from 1 (easy) to 3 (hard).',
                ),
              },
            ),
          ),
        },
      );
}
