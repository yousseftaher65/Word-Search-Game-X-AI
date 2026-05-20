import 'package:flutter/material.dart';

import '../utils/app_colors.dart';
import '../utils/app_responsive.dart';
import '../utils/app_sizes.dart';
import '../utils/app_spacing.dart';
import '../utils/app_text_styles.dart';

class GradientButton extends StatelessWidget {
  const GradientButton({
    required this.label,
    required this.onPressed,
    this.subtitle,
    super.key,
  });

  final String label;
  final VoidCallback onPressed;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    final double verticalPadding =
        AppResponsive.spacing(context, AppSpacing.md);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppColors.primary,
                AppColors.primaryContainer,
              ],
            ),
          ),
          child: SizedBox(
            height: AppSizes.buttonMinHeight,
            child: TextButton(
              onPressed: onPressed,
              style: TextButton.styleFrom(
                foregroundColor: AppColors.onPrimary,
                padding: EdgeInsets.symmetric(vertical: verticalPadding),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                ),
              ),
              child: Text(
                label,
                style: AppTextStyles.titleMd.copyWith(
                  color: AppColors.onPrimary,
                  fontWeight: FontWeight.w700,
                  fontSize: 20,
                ),
              ),
            ),
          ),
        ),
        if (subtitle != null) ...[
          SizedBox(height: AppResponsive.spacing(context, AppSpacing.sm)),
          Text(
            subtitle!,
            textAlign: TextAlign.center,
            style: AppTextStyles.labelMd,
          ),
        ],
      ],
    );
  }
}
