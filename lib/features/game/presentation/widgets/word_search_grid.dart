import 'package:flutter/material.dart';
import 'word_search_grid_style.dart';

/// A highly customizable, decoupled Word Search Grid widget.
class WordSearchGrid extends StatelessWidget {
  final int itemCount;
  final int crossAxisCount;
  final double cellSize;
  final double cellPadding;
  final String Function(int index) getCellLetter;
  final WordSearchGridStyle style;
  final void Function(int index)? onDragStart;
  final void Function(int index)? onDragUpdate;
  final VoidCallback? onDragEnd;

  const WordSearchGrid({
    super.key,
    required this.itemCount,
    required this.crossAxisCount,
    required this.cellSize,
    this.cellPadding = 0.0,
    required this.getCellLetter,
    required this.style,
    this.onDragStart,
    this.onDragUpdate,
    this.onDragEnd,
  });

  @override
  Widget build(BuildContext context) {
    if (itemCount == 0 || crossAxisCount == 0) return const SizedBox.shrink();

    final int rowCount = (itemCount / crossAxisCount).ceil();
    final double totalWidth = 
        (crossAxisCount * cellSize) + ((crossAxisCount - 1) * cellPadding);
    final double totalHeight = 
        (rowCount * cellSize) + ((rowCount - 1) * cellPadding);

    return GestureDetector(
      onPanDown: (details) => _handleTouch(details.localPosition, onDragStart),
      onPanUpdate: (details) => _handleTouch(details.localPosition, onDragUpdate),
      onPanEnd: (_) => onDragEnd?.call(),
      child: CustomPaint(
        size: Size(totalWidth, totalHeight),
        painter: _WordSearchGridPainter(
          itemCount: itemCount,
          crossAxisCount: crossAxisCount,
          cellSize: cellSize,
          cellPadding: cellPadding,
          getCellLetter: getCellLetter,
          style: style,
        ),
      ),
    );
  }

  void _handleTouch(Offset localPosition, void Function(int index)? callback) {
    if (callback == null) return;
    if (localPosition.dx < 0 || localPosition.dy < 0) return;

    final cellTotalSize = cellSize + cellPadding;

    int col = (localPosition.dx / cellTotalSize).floor();
    int row = (localPosition.dy / cellTotalSize).floor();

    if (col >= 0 && col < crossAxisCount) {
      int index = row * crossAxisCount + col;
      if (index >= 0 && index < itemCount) {
        callback(index);
      }
    }
  }
}

class _WordSearchGridPainter extends CustomPainter {
  final int itemCount;
  final int crossAxisCount;
  final double cellSize;
  final double cellPadding;
  final String Function(int index) getCellLetter;
  final WordSearchGridStyle style;

  _WordSearchGridPainter({
    required this.itemCount,
    required this.crossAxisCount,
    required this.cellSize,
    required this.cellPadding,
    required this.getCellLetter,
    required this.style,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final cellTotalSize = cellSize + cellPadding;

    for (int i = 0; i < itemCount; i++) {
      final int row = i ~/ crossAxisCount;
      final int col = i % crossAxisCount;

      final double x = col * cellTotalSize;
      final double y = row * cellTotalSize;

      final rect = Rect.fromLTWH(x, y, cellSize, cellSize);

      final paint = Paint()
        ..color = style.getBackgroundColor(i)
        ..style = PaintingStyle.fill;

      canvas.drawRRect(
        RRect.fromRectAndRadius(rect, style.getRadius(i)),
        paint,
      );

      final textStyle = style.getTextStyle(i);
      final letter = getCellLetter(i);

      final textPainter = TextPainter(
        text: TextSpan(
          text: letter,
          style: textStyle,
        ),
        textDirection: TextDirection.ltr,
        textAlign: TextAlign.center,
      );

      textPainter.layout(minWidth: cellSize, maxWidth: cellSize);
      final textOffset = Offset(
        x,
        y + (cellSize - textPainter.height) / 2,
      );

      textPainter.paint(canvas, textOffset);
    }
  }

  @override
  bool shouldRepaint(covariant _WordSearchGridPainter oldDelegate) {
    return true;
  }
}
