import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/word_palette.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_responsive.dart';
import '../../../../core/utils/app_sizes.dart';
import '../../../../core/utils/app_spacing.dart';
import '../../../../core/utils/app_text_styles.dart';
import '../../domain/entities/cell_entity.dart';
import '../cubit/game_cubit.dart';
import 'word_search_grid.dart';
import 'word_search_grid_style.dart';

class GameGridSection extends StatelessWidget {
  const GameGridSection({
    required this.cells,
    required this.gridSize,
    super.key,
  });

  final List<CellEntity> cells;
  final int gridSize;

  @override
  Widget build(BuildContext context) {
    final double cellSize = _calculateCellSize(context);

    return RepaintBoundary(
      child: Container(
        padding: const EdgeInsets.all(AppSizes.gridContainerPadding),
        decoration: BoxDecoration(
          color: AppColors.surfaceContainerLowest,
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        ),
        child: Center(
          child: WordSearchGrid(
            itemCount: cells.length,
            crossAxisCount: gridSize,
            cellSize: cellSize,
            cellPadding: AppSizes.gridGapBase,
            getCellLetter: (int index) => cells[index].letter,
            style: WordSearchGridStyle(
              getBackgroundColor: (int index) => _backgroundColor(cells[index]),
              getTextStyle: (int index) => _textStyle(cells[index]),
              getRadius: (_) => const Radius.circular(AppSpacing.radiusMd),
            ),
            onDragStart: (int index) =>
                context.read<GameCubit>().startSelection(index),
            onDragUpdate: (int index) =>
                context.read<GameCubit>().updateSelection(index),
            onDragEnd: () => context.read<GameCubit>().submitSelection(),
          ),
        ),
      ),
    );
  }

  Color _backgroundColor(CellEntity cell) {
    if (cell.isSelected) {
      return AppColors.primary;
    }
    if (cell.isMatched && cell.matchedColorIndex != null) {
      return WordPalette.colorAt(cell.matchedColorIndex!);
    }
    return AppColors.surfaceContainerHigh;
  }

  TextStyle _textStyle(CellEntity cell) {
    if (cell.isSelected) {
      return AppTextStyles.gridLetter.copyWith(color: AppColors.onPrimary);
    }
    if (cell.isMatched && cell.matchedColorIndex != null) {
      return AppTextStyles.gridLetter.copyWith(
        color: WordPalette.onColorAt(cell.matchedColorIndex!),
      );
    }
    return AppTextStyles.gridLetter.copyWith(color: AppColors.onSurface);
  }

  double _calculateCellSize(BuildContext context) {
    final double width = AppResponsive.width(context);
    final double horizontalPadding = AppResponsive.spacing(context, 24) +
        AppResponsive.spacing(context, 32);
    final double availableWidth = width -
        horizontalPadding -
        (AppSizes.gridContainerPadding * 2) -
        ((gridSize - 1) * AppSizes.gridGapBase);

    return availableWidth / gridSize;
  }
}
