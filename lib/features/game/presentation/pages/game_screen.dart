import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/app_routes.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_responsive.dart';
import '../../../../core/utils/app_spacing.dart';
import '../../../../core/utils/app_strings.dart';
import '../cubit/game_cubit.dart';
import '../cubit/game_state.dart';
import '../widgets/found_word_banner.dart';
import '../widgets/game_clues_section.dart';
import '../widgets/game_grid_section.dart';
import '../widgets/game_play_header.dart';

class GameScreen extends StatelessWidget {
  const GameScreen({required this.onPuzzleCompleted, super.key});

  final VoidCallback onPuzzleCompleted;

  @override
  Widget build(BuildContext context) {
    return BlocListener<GameCubit, GameState>(
      listenWhen: (GameState previous, GameState current) =>
          !previous.isCompleted && current.isCompleted,
      listener: (context, state) => onPuzzleCompleted(),
      child: Scaffold(
        backgroundColor: AppColors.surface,
        body: BlocBuilder<GameCubit, GameState>(
          builder: (BuildContext context, GameState state) {
            if (state.isLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state.errorMessage != null) {
              return Center(
                child: Text(
                  state.errorMessage ?? AppStrings.errorGeneric,
                  textAlign: TextAlign.center,
                ),
              );
            }

            final EdgeInsets pagePadding = AppResponsive.pagePadding(context);
            final bool isDragging = state.startIndex != null;

            return Column(
              children: [
                Padding(
                  padding: pagePadding.copyWith(
                    top: AppSpacing.xxxl,
                    bottom: AppSpacing.md,
                  ),
                  child: GamePlayHeader(
                    category: state.category.isEmpty
                        ? AppStrings.gameFallbackCategory
                        : state.category,
                    gridSize: state.gridSize,
                    elapsedSeconds: state.elapsedSeconds,
                    onBack: () =>
                        GoRouter.of(context).goNamed(AppRoutes.homeName),
                  ),
                ),
                Padding(
                  padding: pagePadding.copyWith(top: 0, bottom: AppSpacing.md),
                  child: GameGridSection(
                    cells: state.cells,
                    gridSize: state.gridSize,
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: pagePadding.copyWith(top: 0),
                    child: GameCluesSection(
                      clues: state.displayClues,
                      scrollable: !isDragging,
                      onSolve: () {
                        if (!context.read<GameCubit>().solvePuzzle()) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(AppStrings.errorInvalidGrid),
                            ),
                          );
                        }
                      },
                    ),
                  ),
                ),
                if (state.lastFoundWord != null)
                  FoundWordBanner(
                    word: state.lastFoundWord!,
                    letterCount: state.lastFoundWord!.length,
                    onDismiss: () =>
                        context.read<GameCubit>().dismissFoundWordBanner(),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}
