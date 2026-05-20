import 'clue_entity.dart';

class GameSessionEntity {
  const GameSessionEntity({
    required this.topic,
    required this.category,
    required this.gridSize,
    required this.gridLetters,
    required this.clues,
    required this.startingEnergy,
  });

  final String topic;
  final String category;
  final int gridSize;
  final List<String> gridLetters;
  final List<ClueEntity> clues;
  final int startingEnergy;
}
