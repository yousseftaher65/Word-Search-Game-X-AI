extension ListExtensions<T> on List<T> {
  T? get firstOrNull => isEmpty ? null : first;
  T? get lastOrNull => isEmpty ? null : last;
  List<T> get randomized => [...this]..shuffle();
  bool hasIndex(int index) => index >= 0 && index < length;
  T? getOrNull(int index) => hasIndex(index) ? this[index] : null;
}

extension GridExtensions on List<List<String>> {
  // Puzzle grid specific
  bool isValidGrid(int size) =>
      length == size && every((row) => row.length == size);
  String letterAt(int row, int col) =>
      getOrNull(row)?.getOrNull(col) ?? '';
  List<List<String>> deepCopy() =>
      map((row) => List<String>.from(row)).toList();
}