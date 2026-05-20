import 'package:flutter/material.dart';

import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_text_styles.dart';
import '../../../../core/utils/app_spacing.dart';
import '../../../../core/utils/app_strings.dart';
import '../../../../core/utils/assets.gen.dart';

/// A card that shows an AI-generated clue for a target word.
///
/// Displays a numbered hint with description, letter count, and difficulty
/// stars — WITHOUT revealing the actual word. The word is only revealed
/// via [FoundWordBanner] when the player finds it in the grid.
class ClueCard extends StatelessWidget {
  final int clueNumber;
  final String clueText;
  final int letterCount;
  final int difficulty;
  final bool isFound;

  const ClueCard({
    super.key,
    required this.clueNumber,
    required this.clueText,
    required this.letterCount,
    this.difficulty = 1,
    this.isFound = false,
  });

  @override
  Widget build(BuildContext context) {
    final String clueNumberLabel = clueNumber.toString().padLeft(2, '0');
    final String letterCountLabel =
        '$letterCount ${AppStrings.gameLettersSuffix}';

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: isFound
            ? AppColors.primary.withValues(alpha: 0.08)
            : AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: isFound
                  ? AppColors.primary.withValues(alpha: 0.15)
                  : AppColors.surfaceContainerHigh,
              borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
            ),
            alignment: Alignment.center,
            child: isFound
                ? Assets.images.icons.autoAwesome.svg(
                    width: 16,
                    height: 16,
                    colorFilter: const ColorFilter.mode(
                      AppColors.primary,
                      BlendMode.srcIn,
                    ),
                  )
                : Text(
                    clueNumberLabel,
                    style: AppTextStyles.labelMd.copyWith(
                      color: AppColors.onSurfaceVariant,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Text(
              clueText,
              style: AppTextStyles.bodyMd.copyWith(
                color: isFound
                    ? AppColors.onSurfaceVariant
                    : AppColors.onSurface,
                decoration: isFound ? TextDecoration.lineThrough : null,
                decorationColor: AppColors.onSurfaceVariant,
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                letterCountLabel,
                style: AppTextStyles.labelMd.copyWith(
                  color: isFound
                      ? AppColors.primary
                      : AppColors.onSurfaceVariant,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: List<Widget>.generate(3, (int index) {
                  final bool isFilled = index < difficulty;
                  return Padding(
                    padding: const EdgeInsets.only(left: 2),
                    child: Assets.images.icons.star.svg(
                      width: 14,
                      height: 14,
                      colorFilter: ColorFilter.mode(
                        isFilled
                            ? AppColors.tertiaryContainer
                            : AppColors.outline,
                        BlendMode.srcIn,
                      ),
                    ),
                  );
                }),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
