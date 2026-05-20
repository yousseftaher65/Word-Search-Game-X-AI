import '../../../../core/config/ai_config.dart';
import '../../domain/entities/clue_entity.dart';
import '../../domain/entities/game_session_entity.dart';
import '../placement/placed_puzzle_model.dart';
import '../placement/puzzle_grid_placer.dart';

class PuzzleWordModel {
  const PuzzleWordModel({
    required this.word,
    required this.description,
    required this.difficulty,
  });

  factory PuzzleWordModel.fromJson(Map<String, dynamic> json) {
    return PuzzleWordModel(
      word: PuzzleResponseModel._readString(json, 'word').toUpperCase(),
      description: PuzzleResponseModel._readString(json, 'description'),
      difficulty: PuzzleResponseModel._readInt(json, 'difficulty'),
    );
  }

  final String word;
  final String description;
  final int difficulty;
}

class PuzzleResponseModel {
  const PuzzleResponseModel({required this.category, required this.words});

  factory PuzzleResponseModel.fromJson(Map<String, dynamic> json) {
    final List<dynamic> wordsJson =
        json['words'] as List<dynamic>? ?? <dynamic>[];

    return PuzzleResponseModel(
      category: _readString(json, 'category'),
      words: wordsJson
          .map(
            (dynamic value) =>
                PuzzleWordModel.fromJson(value as Map<String, dynamic>),
          )
          .toList(),
    );
  }

  final String category;
  final List<PuzzleWordModel> words;

  void validate() {
    if (category.trim().isEmpty) {
      throw const FormatException('category is empty');
    }
    if (words.length < AiConfig.minWordCount ||
        words.length > AiConfig.maxWordCount) {
      throw FormatException('word count ${words.length} is invalid');
    }
    for (final PuzzleWordModel word in words) {
      _validateWord(word);
    }
  }

  GameSessionEntity toGameSession({
    required String topic,
    PuzzleGridPlacer? placer,
    int startingEnergy = AiConfig.defaultStartingEnergy,
  }) {
    final PlacedPuzzleModel placed = (placer ?? PuzzleGridPlacer()).place(this);
    final List<ClueEntity> clues = placed.toClues();
    clues.sort(
      (ClueEntity a, ClueEntity b) => a.clueIndex.compareTo(b.clueIndex),
    );

    return GameSessionEntity(
      topic: topic,
      category: category.trim(),
      gridSize: placed.gridSize,
      gridLetters: placed.gridLetters,
      clues: clues,
      startingEnergy: startingEnergy,
    );
  }

  static void _validateWord(PuzzleWordModel word) {
    final String normalized = word.word.trim();
    // Detect if Arabic or English
    final bool isArabic = RegExp(r'[\u0600-\u06FF]').hasMatch(normalized);

    if (isArabic) {
      if (!RegExp(r'^[\u0600-\u06FF]+$').hasMatch(normalized)) {
        throw FormatException('invalid Arabic word characters: ${word.word}');
      }
    } else {
      if (!RegExp(r'^[A-Z]+$').hasMatch(normalized.toUpperCase())) {
        throw FormatException('invalid English word characters: ${word.word}');
      }
    }

    if (normalized.length < AiConfig.minWordLength ||
        normalized.length > AiConfig.maxWordLength) {
      throw FormatException('word length invalid: ${word.word}');
    }
    if (word.description.trim().isEmpty) {
      throw FormatException('description empty for ${word.word}');
    }
    if (word.difficulty < 1 || word.difficulty > 3) {
      throw FormatException('difficulty invalid for ${word.word}');
    }
  }

  static String _readString(Map<String, dynamic> json, String key) {
    final Object? value = json[key];
    if (value is! String || value.trim().isEmpty) {
      throw FormatException('missing or invalid $key');
    }
    return value.trim();
  }

  static int _readInt(Map<String, dynamic> json, String key) {
    final Object? value = json[key];
    if (value is int) {
      return value;
    }
    if (value is num) {
      return value.toInt();
    }
    throw FormatException('missing or invalid $key');
  }
}
