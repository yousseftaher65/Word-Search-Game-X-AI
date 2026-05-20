class CellEntity {
  final int index;
  final String letter;
  final bool isSelected;
  final bool isMatched;
  final int? matchedColorIndex;

  const CellEntity({
    required this.index,
    required this.letter,
    this.isSelected = false,
    this.isMatched = false,
    this.matchedColorIndex,
  });

  CellEntity copyWith({
    int? index,
    String? letter,
    bool? isSelected,
    bool? isMatched,
    int? matchedColorIndex,
    bool clearMatchedColorIndex = false,
  }) {
    return CellEntity(
      index: index ?? this.index,
      letter: letter ?? this.letter,
      isSelected: isSelected ?? this.isSelected,
      isMatched: isMatched ?? this.isMatched,
      matchedColorIndex: clearMatchedColorIndex
          ? null
          : (matchedColorIndex ?? this.matchedColorIndex),
    );
  }
}
