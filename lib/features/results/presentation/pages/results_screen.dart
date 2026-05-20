import 'package:flutter/material.dart';

import '../../../../core/di/injection_container.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_responsive.dart';
import '../../../../core/utils/app_spacing.dart';
import '../../../../core/utils/app_strings.dart';
import '../../../../core/utils/app_text_styles.dart';
import '../../../../core/utils/assets.gen.dart';
import '../../../../core/widgets/gradient_button.dart';
import '../../../game/data/coordinator/puzzle_generation_coordinator.dart';
import '../../domain/results_route_args.dart';
import '../widgets/stat_card.dart';

class ResultsScreen extends StatefulWidget {
  const ResultsScreen({
    required this.args,
    required this.onPlayAgain,
    required this.onNewQuest,
    this.onPrefetch,
    super.key,
  });

  final ResultsRouteArgs args;
  final VoidCallback onPlayAgain;
  final VoidCallback onNewQuest;
  final VoidCallback? onPrefetch;

  @override
  State<ResultsScreen> createState() => _ResultsScreenState();
}

class _ResultsScreenState extends State<ResultsScreen> {
  @override
  void initState() {
    super.initState();
    if (widget.onPrefetch != null) {
      widget.onPrefetch!();
    } else {
      sl<PuzzleGenerationCoordinator>().prefetch(topic: widget.args.topic);
    }
  }

  @override
  Widget build(BuildContext context) {
    final EdgeInsets pagePadding = AppResponsive.pagePadding(context);
    final int score = 12000 + (widget.args.foundWords.length * 750);
    final String timeSpent =
        '${(widget.args.elapsedSeconds ~/ 60).toString().padLeft(2, '0')}:'
        '${(widget.args.elapsedSeconds % 60).toString().padLeft(2, '0')}';

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        top: true,
        bottom: false,
        child: SingleChildScrollView(
          padding: pagePadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.md,
                  vertical: AppSpacing.sm,
                ),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                ),
                child: Text(
                  AppStrings.resultVictoryBadge,
                  style: AppTextStyles.labelMd.copyWith(
                    color: AppColors.primary,
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Text(AppStrings.resultRankLabel, style: AppTextStyles.headlineMd),
              const SizedBox(height: AppSpacing.xxl),
              Text(
                '$score',
                style: AppTextStyles.displayLg.copyWith(
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                AppStrings.resultTotalPointsLabel,
                style: AppTextStyles.labelMd,
              ),
              const SizedBox(height: AppSpacing.xxl),
              Row(
                children: [
                  Expanded(
                    child: StatCard(
                      label: AppStrings.resultTimeSpent,
                      value: timeSpent,
                      icon: Assets.images.icons.timer,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: StatCard(
                      label: AppStrings.resultWordsFound,
                      value: '${widget.args.foundWords.length}',
                      icon: Assets.images.icons.target,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: StatCard(
                      label: AppStrings.resultAccuracy,
                      value: '100%',
                      icon: Assets.images.icons.star,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.xxl),
              Text(
                AppStrings.resultBestWordsTitle,
                style: AppTextStyles.titleMd,
              ),
              const SizedBox(height: AppSpacing.md),
              Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.sm,
                children: widget.args.foundWords.map((String word) {
                  return Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.md,
                      vertical: AppSpacing.sm,
                    ),
                    decoration: BoxDecoration(
                      color:
                          AppColors.tertiaryContainer.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                    ),
                    child: Text(
                      '$word +150',
                      style: AppTextStyles.bodyMd.copyWith(
                        color: AppColors.tertiary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: AppSpacing.xxl),
              Text(
                AppStrings.resultSuggestedTitle,
                style: AppTextStyles.titleMd,
              ),
              const SizedBox(height: AppSpacing.md),
              const Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.sm,
                children: [
                  _SuggestionChip(
                    label: AppStrings.resultSuggestionQuantumPhysics,
                  ),
                  _SuggestionChip(
                    label: AppStrings.resultSuggestionRenaissanceArt,
                  ),
                  _SuggestionChip(
                    label: AppStrings.resultSuggestionDeepSeaMyths,
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.xxxl),
              GradientButton(
                label: AppStrings.resultPlayAgain,
                onPressed: widget.onPlayAgain,
              ),
              const SizedBox(height: AppSpacing.md),
              Center(
                child: TextButton(
                  onPressed: widget.onNewQuest,
                  child: Text(
                    AppStrings.resultNewQuest,
                    style: AppTextStyles.titleMd.copyWith(
                      color: AppColors.onSurfaceVariant,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SuggestionChip extends StatelessWidget {
  const _SuggestionChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
      ),
      child: Text(label, style: AppTextStyles.bodyMd),
    );
  }
}
