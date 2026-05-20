import '../../domain/entities/clue_entity.dart';

class PlacedWordModel {
  const PlacedWordModel({
    required this.word,
    required this.description,
    required this.difficulty,
    required this.pathIndices,
    required this.colorIndex,
    required this.clueIndex,
  });

  final String word;
  final String description;
  final int difficulty;
  final List<int> pathIndices;
  final int colorIndex;
  final int clueIndex;
}

class PlacedPuzzleModel {
  const PlacedPuzzleModel({
    required this.gridSize,
    required this.gridLetters,
    required this.placedWords,
  });

  final int gridSize;
  final List<String> gridLetters;
  final List<PlacedWordModel> placedWords;

  List<ClueEntity> toClues() {
    return placedWords
        .map(
          (PlacedWordModel placed) => ClueEntity(
            word: placed.word,
            description: placed.description,
            letterCount: placed.word.length,
            difficulty: placed.difficulty,
            pathIndices: placed.pathIndices,
            colorIndex: placed.colorIndex,
            clueIndex: placed.clueIndex,
          ),
        )
        .toList();
  }
}
