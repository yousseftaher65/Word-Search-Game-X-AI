/// Represents an AI-generated clue for a target word in the puzzle.
class ClueEntity {
  final String word;
  final String description;
  final int letterCount;
  final int difficulty;
  final bool isFound;
  final List<int> pathIndices;
  final int colorIndex;
  final int clueIndex;

  const ClueEntity({
    required this.word,
    required this.description,
    required this.letterCount,
    this.difficulty = 1,
    this.isFound = false,
    this.pathIndices = const <int>[],
    this.colorIndex = 0,
    this.clueIndex = 0,
  });

  ClueEntity copyWith({
    String? word,
    String? description,
    int? letterCount,
    int? difficulty,
    bool? isFound,
    List<int>? pathIndices,
    int? colorIndex,
    int? clueIndex,
  }) {
    return ClueEntity(
      word: word ?? this.word,
      description: description ?? this.description,
      letterCount: letterCount ?? this.letterCount,
      difficulty: difficulty ?? this.difficulty,
      isFound: isFound ?? this.isFound,
      pathIndices: pathIndices ?? this.pathIndices,
      colorIndex: colorIndex ?? this.colorIndex,
      clueIndex: clueIndex ?? this.clueIndex,
    );
  }
}
