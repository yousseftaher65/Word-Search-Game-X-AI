import 'package:flutter/material.dart';

import '../utils/app_colors.dart';
import '../utils/app_responsive.dart';
import '../utils/app_sizes.dart';
import '../utils/app_spacing.dart';
import '../utils/app_strings.dart';
import '../utils/app_text_styles.dart';
import '../utils/assets.gen.dart';

class AppBottomNav extends StatelessWidget {
  const AppBottomNav({
    required this.currentIndex,
    required this.onTap,
    super.key,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: AppSizes.bottomNavHeight,
      padding: EdgeInsets.symmetric(
        vertical: AppResponsive.spacing(context, AppSpacing.md),
        horizontal: AppResponsive.spacing(context, AppSpacing.xl),
      ),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(AppSpacing.radiusLg),
          topRight: Radius.circular(AppSpacing.radiusLg),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _AppBottomNavItem(
            label: AppStrings.appPlay,
            icon: currentIndex == 0
                ? Assets.images.icons.playActiveIc
                : Assets.images.icons.play,
            isActive: currentIndex == 0,
            onTap: () => onTap(0),
          ),
          _AppBottomNavItem(
            label: AppStrings.appClues,
            icon: currentIndex == 1
                ? Assets.images.icons.cluesActiveIc
                : Assets.images.icons.autoAwesome,
            isActive: currentIndex == 1,
            onTap: () => onTap(1),
          ),
          _AppBottomNavItem(
            label: AppStrings.appStats,
            icon: currentIndex == 2
                ? Assets.images.icons.statsActiveIc
                : Assets.images.icons.target,
            isActive: currentIndex == 2,
            onTap: () => onTap(2),
          ),
          _AppBottomNavItem(
            label: AppStrings.appLibrary,
            icon: currentIndex == 3
                ? Assets.images.icons.libraryActiveIc
                : Assets.images.icons.dictionary,
            isActive: currentIndex == 3,
            onTap: () => onTap(3),
          ),
        ],
      ),
    );
  }
}

class _AppBottomNavItem extends StatelessWidget {
  const _AppBottomNavItem({
    required this.label,
    required this.icon,
    required this.isActive,
    required this.onTap,
  });

  final String label;
  final SvgGenImage icon;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final Color color = isActive
        ? AppColors.primary
        : AppColors.onSurfaceVariant;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
      child: Container(
        padding: EdgeInsets.symmetric(
          vertical: AppResponsive.spacing(context, AppSpacing.xs),
        ),
        decoration: BoxDecoration(
          color: isActive
              ? AppColors.primary.withValues(alpha: 0.1)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(
            AppResponsive.spacing(context, AppSpacing.radiusLg),
          ),
        ),
        width: AppSizes.navItemWidth,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            icon.svg(
              width: AppSizes.iconLg,
              height: AppSizes.iconLg,
              colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
            ),
            SizedBox(height: AppResponsive.spacing(context, AppSpacing.xs)),
            Text(label, style: AppTextStyles.labelSm.copyWith(color: color)),
          ],
        ),
      ),
    );
  }
}
