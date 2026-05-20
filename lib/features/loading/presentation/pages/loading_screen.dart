import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_responsive.dart';
import '../../../../core/utils/app_spacing.dart';
import '../../../../core/utils/app_strings.dart';
import '../../../../core/utils/app_text_styles.dart';
import '../../../../core/utils/assets.gen.dart';
import '../../../../core/widgets/background_glow_effect.dart';
import '../../../game/data/coordinator/puzzle_generation_coordinator.dart';
import '../../../game/domain/entities/game_session_entity.dart';
import '../cubit/loading_cubit.dart';
import '../cubit/loading_state.dart';
import '../widgets/animated_letter_matrix.dart';

class LoadingScreen extends StatelessWidget {
  const LoadingScreen({
    required this.topic,
    required this.onFinished,
    required this.onCancel,
    this.isQuickReplay = false,
    super.key,
  });

  final String topic;
  final ValueChanged<GameSessionEntity> onFinished;
  final VoidCallback onCancel;
  final bool isQuickReplay;

  @override
  Widget build(BuildContext context) {
    final EdgeInsets pagePadding = AppResponsive.pagePadding(context);

    return BlocListener<LoadingCubit, LoadingState>(
      listenWhen: (LoadingState previous, LoadingState current) =>
          previous.session == null && current.session != null,
      listener: (BuildContext context, LoadingState state) {
        if (state.session != null) {
          onFinished(state.session!);
        }
      },
      child: Scaffold(
      backgroundColor: AppColors.surface,
      body: Stack(
        children: [
          const BackgroundGlowEffect(),
          Padding(
            padding: pagePadding,
            child: Column(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: AppResponsive.spacing(context, AppSpacing.xxl),
                      ),
                      _LoadingTitleBlock(),
                      SizedBox(
                        height: AppResponsive.spacing(context, AppSpacing.xxl),
                      ),
                      Container(
                        padding: const EdgeInsets.all(AppSpacing.lg),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceContainerLowest,
                          borderRadius: BorderRadius.circular(
                            AppSpacing.radiusMd,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.onSurface.withValues(
                                alpha: 0.04,
                              ),
                              blurRadius: 24,
                              spreadRadius: -4,
                            ),
                          ],
                        ),
                        child: const AnimatedLetterMatrix(),
                      ),
                      const Spacer(),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            AppStrings.loadingTitle,
                            style: AppTextStyles.headlineMd.copyWith(
                              fontSize: 32,
                              letterSpacing: -0.8,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(
                            height: AppResponsive.spacing(
                              context,
                              AppSpacing.md,
                            ),
                          ),
                          _TopicPill(topic: topic),
                          SizedBox(
                            height: AppResponsive.spacing(
                              context,
                              AppSpacing.xxxl,
                            ),
                          ),
                          BlocBuilder<LoadingCubit, LoadingState>(
                            builder: (context, LoadingState loadState) {
                              final double width =
                                  MediaQuery.sizeOf(context).width;
                              return Column(
                                children: [
                                  Container(
                                    height: 4,
                                    decoration: BoxDecoration(
                                      color: AppColors.surfaceContainerLow,
                                      borderRadius:
                                          BorderRadius.circular(999),
                                    ),
                                    child: Align(
                                      alignment: Alignment.centerLeft,
                                      child: AnimatedContainer(
                                        duration:
                                            const Duration(milliseconds: 300),
                                        width: width *
                                            loadState.progressFraction *
                                            0.85,
                                        decoration: BoxDecoration(
                                          color: AppColors.primary,
                                          borderRadius:
                                              BorderRadius.circular(999),
                                          boxShadow: [
                                            BoxShadow(
                                              color: AppColors.primary
                                                  .withValues(alpha: 0.4),
                                              blurRadius: 12,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    height: AppResponsive.spacing(
                                      context,
                                      AppSpacing.sm,
                                    ),
                                  ),
                                  Text(
                                    '${AppStrings.loadingElapsedLabel}: '
                                    '${loadState.elapsedSeconds}s',
                                    style: AppTextStyles.labelSm.copyWith(
                                      color: AppColors.onSurfaceVariant,
                                    ),
                                  ),
                                ],
                              );
                            },
                          ),
                          SizedBox(
                            height: AppResponsive.spacing(
                              context,
                              AppSpacing.xxl,
                            ),
                          ),
                          BlocBuilder<LoadingCubit, LoadingState>(
                            builder: (context, LoadingState loadState) {
                              return _MicrocopyCard(
                                message: _phaseMessage(loadState.phase),
                              );
                            },
                          ),
                          SizedBox(
                            height: AppResponsive.spacing(
                              context,
                              AppSpacing.xxl,
                            ),
                          ),
                          _SecondaryFeed(),
                        ],
                      ),
                      const Spacer(),
                    ],
                  ),
                ),
                if (!isQuickReplay) _LoadingFooter(topic: topic),
              ],
            ),
          ),
          BlocBuilder<LoadingCubit, LoadingState>(
            builder: (BuildContext context, LoadingState state) {
              return Positioned(
                left: pagePadding.left,
                right: pagePadding.right,
                bottom: AppSpacing.xxl,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (state.errorMessage != null)
                      _LoadingErrorCard(
                        message: state.errorMessage!,
                        onRetry: () => context
                            .read<LoadingCubit>()
                            .generatePuzzle(
                              topic: topic,
                              isQuickReplay: isQuickReplay,
                            ),
                      ),
                    if (state.isLoading && state.errorMessage == null)
                      TextButton(
                        onPressed: () {
                          context.read<LoadingCubit>().cancel();
                          onCancel();
                        },
                        child: Text(AppStrings.loadingCancel),
                      ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    ),
    );
  }

  String _phaseMessage(PuzzleGenerationPhase phase) {
    switch (phase) {
      case PuzzleGenerationPhase.requesting:
        return AppStrings.loadingPhaseRequesting;
      case PuzzleGenerationPhase.parsing:
        return AppStrings.loadingPhaseParsing;
      case PuzzleGenerationPhase.placing:
        return AppStrings.loadingPhasePlacing;
      case PuzzleGenerationPhase.ready:
        return AppStrings.loadingSubtitle;
      case PuzzleGenerationPhase.failed:
        return AppStrings.errorGeneric;
      case PuzzleGenerationPhase.idle:
        return AppStrings.loadingSubtitle;
    }
  }
}

class _LoadingErrorCard extends StatelessWidget {
  const _LoadingErrorCard({
    required this.message,
    required this.onRetry,
  });

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            message,
            style: AppTextStyles.bodyMd,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpacing.md),
          TextButton(
            onPressed: onRetry,
            child: Text(AppStrings.loadingRetry),
          ),
        ],
      ),
    );
  }
}

class _LoadingTitleBlock extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(left: 18),
      decoration: BoxDecoration(
        border: Border(
          left: BorderSide(
            color: AppColors.primary.withValues(alpha: 0.2),
            width: 2,
          ),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppStrings.homeBrand,
            style: AppTextStyles.headlineMd.copyWith(
              fontSize: 28,
              color: AppColors.primary,
              fontWeight: FontWeight.w400,
            ),
          ),
          Text(
            AppStrings.loadingHeaderSubtitle,
            style: AppTextStyles.labelMd.copyWith(
              color: const Color(0xFFBACBBB).withValues(alpha: 0.7),
              letterSpacing: 1.2,
            ),
          ),
        ],
      ),
    );
  }
}

class _TopicPill extends StatelessWidget {
  const _TopicPill({required this.topic});

  final String topic;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 17, vertical: 7),
      decoration: BoxDecoration(
        color: AppColors.tertiaryContainer.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(
          color: AppColors.tertiaryContainer.withValues(alpha: 0.3),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Assets.images.icons.topic.svg(
            width: 13,
            height: 13,
            colorFilter: const ColorFilter.mode(
              AppColors.tertiaryContainer,
              BlendMode.srcIn,
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Text(
            topic,
            style: AppTextStyles.bodyMd.copyWith(
              fontSize: 14,
              height: 1.5,
              letterSpacing: 0.35,
              color: AppColors.tertiaryContainer,
            ),
          ),
        ],
      ),
    );
  }
}

class _MicrocopyCard extends StatelessWidget {
  const _MicrocopyCard({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 13),
      decoration: BoxDecoration(
        color: AppColors.surfaceVariant.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        border: Border.all(
          color: AppColors.outlineVariant.withValues(alpha: 0.1),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.onSurface.withValues(alpha: 0.04),
            blurRadius: 24,
            spreadRadius: -4,
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Assets.images.icons.neuralPath.svg(
            width: 12,
            height: 12,
            colorFilter: const ColorFilter.mode(
              AppColors.primary,
              BlendMode.srcIn,
            ),
          ),
          const SizedBox(width: 12),
          Text(
            message,
            style: AppTextStyles.bodyMd.copyWith(
              fontSize: 14,
              height: 1.4,
              color: const Color(0xFFBACBBB),
            ),
          ),
        ],
      ),
    );
  }
}

class _SecondaryFeed extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: 0.5,
      child: Column(
        children: [
          Text(
            AppStrings.loadingCrossReferenceLabel,
            style: AppTextStyles.labelSm.copyWith(
              letterSpacing: 2,
              color: const Color(0xFFBACBBB),
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            AppStrings.loadingWordsAnalysedLabel,
            style: AppTextStyles.titleMd.copyWith(
              fontSize: 18,
              color: const Color(0xFF94CCFF),
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}

class _LoadingFooter extends StatelessWidget {
  const _LoadingFooter({required this.topic});

  final String topic;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Opacity(
          opacity: 0.4,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppStrings.loadingSessionLabel,
                    style: AppTextStyles.labelMd,
                  ),
                  Text(
                    'XQ-99-BETA-${(topic.hashCode.abs() % 1000).toString().padLeft(3, '0')}',
                    style: AppTextStyles.labelSm.copyWith(
                      fontFamily: 'monospace',
                      color: AppColors.onSurface,
                    ),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    AppStrings.loadingAlgorithmLabel,
                    style: AppTextStyles.labelMd,
                  ),
                  Text(
                    'SEMANTIC_DENSITY_v4.2',
                    style: AppTextStyles.labelSm.copyWith(
                      color: AppColors.onSurface,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
