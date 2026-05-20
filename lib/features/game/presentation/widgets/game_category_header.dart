import 'package:flutter/material.dart';

import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_spacing.dart';
import '../../../../core/utils/app_strings.dart';
import '../../../../core/utils/app_text_styles.dart';

class GameCategoryHeader extends StatelessWidget {
  const GameCategoryHeader({required this.category, super.key});

  final String category;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppStrings.gameCategoryLabel,
          style: AppTextStyles.labelMd.copyWith(
            color: AppColors.primary,
            letterSpacing: 1.2,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          category.isEmpty ? AppStrings.gameFallbackCategory : category,
          style: AppTextStyles.headlineMd,
        ),
      ],
    );
  }
}
