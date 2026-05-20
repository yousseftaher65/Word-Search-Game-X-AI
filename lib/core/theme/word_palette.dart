import 'package:flutter/material.dart';

import '../utils/app_colors.dart';

/// Distinct highlight colors for matched words on the grid.
abstract final class WordPalette {
  static const List<Color> matchColors = <Color>[
    AppColors.primary,
    AppColors.tertiaryContainer,
    Color(0xFF5B9FD4),
    Color(0xFFB388FF),
    Color(0xFFFF8A65),
    Color(0xFF4DD0E1),
    Color(0xFFAED581),
    Color(0xFFFFB74D),
  ];

  static Color colorAt(int index) =>
      matchColors[index % matchColors.length];

  static Color onColorAt(int index) {
    final Color background = colorAt(index);
    return background == AppColors.primary
        ? AppColors.onPrimary
        : AppColors.onSurface;
  }
}
