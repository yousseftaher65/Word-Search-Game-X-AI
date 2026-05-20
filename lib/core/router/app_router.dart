import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../di/injection_container.dart';
import '../logging/puzzle_flow_logger.dart';
import '../utils/app_strings.dart';
import 'app_routes.dart';
import 'not_found_screen.dart';

import '../../features/home/presentation/pages/home_screen.dart';
import '../../features/loading/presentation/cubit/loading_cubit.dart';
import '../../features/loading/presentation/pages/loading_screen.dart';
import '../../features/loading/domain/loading_route_args.dart';
import '../../features/game/domain/entities/game_session_entity.dart';
import '../../features/game/data/coordinator/puzzle_generation_coordinator.dart';
import '../../features/app_shell/presentation/pages/app_shell_screen.dart';
import '../../features/clues/presentation/pages/clues_screen.dart';
import '../../features/game/presentation/cubit/game_cubit.dart';
import '../../features/game/presentation/pages/game_screen.dart';
import '../../features/library/presentation/pages/library_screen.dart';
import '../../features/results/presentation/pages/results_screen.dart';
import '../../features/results/domain/results_route_args.dart';
import '../../features/stats/presentation/pages/stats_screen.dart';

class AppRouter {
  AppRouter._();

  static final GoRouter router = GoRouter(
    initialLocation: AppRoutes.homePath,
    routes: [
      GoRoute(
        path: AppRoutes.loadingPath,
        name: AppRoutes.loadingName,
        builder: (context, state) {
          final LoadingRouteArgs? args = state.extra as LoadingRouteArgs?;
          final String topic = args?.topic ?? AppStrings.gameDefaultTopic;
          final bool isQuickReplay = args?.isQuickReplay ?? false;

          return BlocProvider<LoadingCubit>(
            create: (_) => sl.get<LoadingCubit>()
              ..generatePuzzle(topic: topic, isQuickReplay: isQuickReplay),
            child: LoadingScreen(
              topic: topic,
              isQuickReplay: isQuickReplay,
              onCancel: () => GoRouter.of(context).goNamed(AppRoutes.homeName),
              onFinished: (GameSessionEntity session) {
                GoRouter.of(context).goNamed(
                  AppRoutes.playName,
                  extra: LoadingRouteArgs(topic: topic, session: session),
                );
              },
            ),
          );
        },
      ),
      GoRoute(
        path: AppRoutes.resultsPath,
        name: AppRoutes.resultsName,
        builder: (context, state) {
          final ResultsRouteArgs? args = state.extra as ResultsRouteArgs?;
          final ResultsRouteArgs safeArgs = args ??
              const ResultsRouteArgs(
                topic: AppStrings.gameDefaultTopic,
                category: AppStrings.gameDefaultTopic,
                foundWords: <String>[],
                elapsedSeconds: 0,
              );

          return ResultsScreen(
            args: safeArgs,
            onPlayAgain: () {
              GoRouter.of(context).goNamed(
                AppRoutes.loadingName,
                extra: LoadingRouteArgs(
                  topic: safeArgs.topic,
                  isQuickReplay: true,
                ),
              );
            },
            onNewQuest: () => GoRouter.of(context).goNamed(AppRoutes.homeName),
          );
        },
      ),
      GoRoute(
        path: AppRoutes.playPath,
        name: AppRoutes.playName,
        builder: (context, state) {
          final LoadingRouteArgs? args = state.extra as LoadingRouteArgs?;
          final String topic = args?.topic ?? AppStrings.gameDefaultTopic;
          final GameSessionEntity? session = args?.session;

          return BlocProvider<GameCubit>(
            create: (_) {
              final GameCubit cubit = sl.get<GameCubit>();
              if (session != null) {
                cubit.loadSession(session);
              } else {
                cubit.loadGame(topic: topic);
              }
              return cubit;
            },
            child: Builder(
              builder: (providerContext) {
                return GameScreen(
                  onPuzzleCompleted: () {
                    final gameState = providerContext.read<GameCubit>().state;
                    GoRouter.of(providerContext).pushNamed(
                      AppRoutes.resultsName,
                      extra: ResultsRouteArgs(
                        topic: gameState.topic,
                        category: gameState.category,
                        foundWords: gameState.foundWords,
                        elapsedSeconds: gameState.elapsedSeconds,
                      ),
                    );
                  },
                );
              },
            ),
          );
        },
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return AppShellScreen(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.homePath,
                name: AppRoutes.homeName,
                builder: (context, state) => HomeScreen(
                  onGeneratePuzzle: (String topic) {
                    final String safeTopic = topic.trim().isEmpty
                        ? AppStrings.gameDefaultTopic
                        : topic.trim();

                    sl<PuzzleFlowLogger>().generatePressed(topic: safeTopic);
                    sl<PuzzleGenerationCoordinator>().generate(topic: safeTopic);

                    GoRouter.of(context).goNamed(
                      AppRoutes.loadingName,
                      extra: LoadingRouteArgs(topic: safeTopic),
                    );
                  },
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.cluesPath,
                name: AppRoutes.cluesName,
                builder: (context, state) => const CluesScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.statsPath,
                name: AppRoutes.statsName,
                builder: (context, state) => const StatsScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.libraryPath,
                name: AppRoutes.libraryName,
                builder: (context, state) => const LibraryScreen(),
              ),
            ],
          ),
        ],
      ),
    ],
    errorBuilder: (context, state) => const NotFoundScreen(),
  );
}
