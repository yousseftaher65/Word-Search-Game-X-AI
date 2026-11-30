import 'package:flutter/material.dart';

import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_spacing.dart';
import '../../../../core/utils/app_strings.dart';
import '../../../../core/utils/app_text_styles.dart';
import '../../../../core/utils/assets.gen.dart';
import '../../domain/entities/clue_entity.dart';
import 'clue_card.dart';

class GameCluesSection extends StatelessWidget {
  const GameCluesSection({
    required this.clues,
    required this.scrollable,
    required this.onSolve,
    super.key,
  });

  final List<ClueEntity> clues;
  final bool scrollable;
  final VoidCallback onSolve;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Assets.images.icons.autoAwesome.svg(
              width: 18,
              height: 18,
              colorFilter: const ColorFilter.mode(
                AppColors.tertiaryContainer,
                BlendMode.srcIn,
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Text(
                AppStrings.gameAiCluesTitle,
                style: AppTextStyles.titleMd,
              ),
            ),
            TextButton(
              onPressed: onSolve,
              child: const Text(AppStrings.gameSolvePuzzle),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        Expanded(
          child: ListView.builder(
            physics: scrollable
                ? const BouncingScrollPhysics()
                : const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.zero,
            itemCount: clues.length,
            itemBuilder: (BuildContext context, int index) {
              final ClueEntity clue = clues[index];
              final bool showSolvedHeader = clue.isFound &&
                  (index == 0 || !clues[index - 1].isFound);

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (showSolvedHeader)
                    Padding(
                      padding: const EdgeInsets.only(
                        top: AppSpacing.sm,
                        bottom: AppSpacing.sm,
                      ),
                      child: Text(
                        AppStrings.gameSolvedCluesLabel,
                        style: AppTextStyles.labelMd.copyWith(
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                    ),
                  Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                    child: ClueCard(
                      clueNumber: clue.clueIndex + 1,
                      clueText: clue.description,
                      letterCount: clue.letterCount,
                      difficulty: clue.difficulty,
                      isFound: clue.isFound,
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}
