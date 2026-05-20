import 'package:flutter/material.dart';

import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_sizes.dart';
import '../../../../core/utils/app_spacing.dart';
import '../../../../core/utils/app_text_styles.dart';
import '../../../../core/utils/assets.gen.dart';

class StatCard extends StatelessWidget {
  const StatCard({
    required this.label,
    required this.value,
    required this.icon,
    super.key,
  });

  final String label;
  final String value;
  final SvgGenImage icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: AppSizes.statsCardHeight,
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          icon.svg(
            width: AppSizes.iconLg,
            height: AppSizes.iconLg,
            colorFilter: const ColorFilter.mode(
              AppColors.primary,
              BlendMode.srcIn,
            ),
          ),
          const Spacer(),
          Text(value, style: AppTextStyles.titleMd),
          const SizedBox(height: AppSpacing.xs),
          Text(label, style: AppTextStyles.labelMd),
        ],
      ),
    );
  }
}
