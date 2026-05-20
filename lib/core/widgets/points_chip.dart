import 'package:flutter/material.dart';

import '../utils/app_colors.dart';
import '../utils/app_spacing.dart';
import '../utils/app_text_styles.dart';
import '../utils/assets.gen.dart';

class PointsChip extends StatelessWidget {
  const PointsChip({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
      ),
      child: Row(
        children: [
          Assets.images.icons.rocket.svg(
            width: 12,
            height: 12,
            colorFilter: const ColorFilter.mode(
              AppColors.tertiaryContainer,
              BlendMode.srcIn,
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Text(
            '1,250 pts',
            style: AppTextStyles.bodyMd.copyWith(
              fontSize: 14,
              height: 1.4,
              color: AppColors.primaryContainer,
            ),
          ),
        ],
      ),
    );
  }
}
