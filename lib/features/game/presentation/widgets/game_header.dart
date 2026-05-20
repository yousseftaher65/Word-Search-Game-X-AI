import 'package:flutter/material.dart';

import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_spacing.dart';
import '../../../../core/utils/app_strings.dart';
import '../../../../core/utils/app_text_styles.dart';
import '../../../../core/utils/assets.gen.dart';

class GameHeader extends StatelessWidget {
  const GameHeader({required this.energyUnits, super.key});

  final int energyUnits;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(AppSpacing.sm),
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
              ),
              child: Assets.images.icons.gridView.svg(
                width: 18,
                height: 18,
                colorFilter: const ColorFilter.mode(
                  AppColors.primary,
                  BlendMode.srcIn,
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Text(AppStrings.appName, style: AppTextStyles.titleMd),
          ],
        ),
        Row(
          children: [
            Text(
              '$energyUnits',
              style: AppTextStyles.titleMd.copyWith(color: AppColors.primary),
            ),
            const SizedBox(width: AppSpacing.xs),
            Assets.images.icons.rocket.svg(
              width: 18,
              height: 18,
              colorFilter: const ColorFilter.mode(
                AppColors.primary,
                BlendMode.srcIn,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
