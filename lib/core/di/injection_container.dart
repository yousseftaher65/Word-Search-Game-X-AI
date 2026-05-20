import 'package:firebase_ai/firebase_ai.dart';
import 'package:get_it/get_it.dart';

import '../config/ai_config.dart';

import '../logging/app_logger.dart';
import '../logging/puzzle_flow_logger.dart';
import '../../features/game/data/cache/puzzle_session_cache.dart';
import '../../features/game/data/coordinator/puzzle_generation_coordinator.dart';
import '../../features/game/data/datasource/ai_puzzle_data_source.dart';
import '../../features/game/data/logging/ai_puzzle_generation_observer.dart';
import '../../features/game/data/placement/puzzle_grid_placer.dart';
import '../../features/game/data/repositories/game_repository_impl.dart';
import '../../features/game/domain/repositories/i_game_repository.dart';
import '../../features/game/domain/usecases/get_initial_game_session_use_case.dart';
import '../../features/game/presentation/cubit/game_cubit.dart';
import '../../features/loading/presentation/cubit/loading_cubit.dart';

final GetIt sl = GetIt.instance;

Future<void> initDependencies() async {
  sl.registerLazySingleton<AppLogger>(AppLogger.new);
  sl.registerLazySingleton<PuzzleFlowLogger>(
    () => PuzzleFlowLogger(sl<AppLogger>()),
  );
  sl.registerLazySingleton<PuzzleSessionCache>(() => PuzzleSessionCache());
  sl.registerLazySingleton<GenerativeModel>(
    () => FirebaseAI.googleAI().generativeModel(
      model: AiConfig.modelName,
    ),
  );
  sl.registerLazySingleton<AiPuzzleDataSource>(
    () => AiPuzzleDataSource(
      model: sl<GenerativeModel>(),
      logger: sl<AppLogger>(),
      observers: <AiPuzzleGenerationObserver>[
        LoggingAiPuzzleGenerationObserver(sl<AppLogger>()),
      ],
    ),
  );
  sl.registerLazySingleton<PuzzleGridPlacer>(PuzzleGridPlacer.new);
  sl.registerLazySingleton<IGameRepository>(
    () => GameRepositoryImpl(
      sl<AiPuzzleDataSource>(),
      flowLogger: sl<PuzzleFlowLogger>(),
      placer: sl<PuzzleGridPlacer>(),
    ),
  );
  sl.registerLazySingleton<GetInitialGameSessionUseCase>(
    () => GetInitialGameSessionUseCase(sl<IGameRepository>()),
  );
  sl.registerLazySingleton<PuzzleGenerationCoordinator>(
    () => PuzzleGenerationCoordinator(
      sl<IGameRepository>(),
      sl<PuzzleSessionCache>(),
    ),
  );
  sl.registerFactory<GameCubit>(
    () => GameCubit(sl<GetInitialGameSessionUseCase>()),
  );
  sl.registerFactory<LoadingCubit>(
    () => LoadingCubit(
      sl<PuzzleGenerationCoordinator>(),
      flowLogger: sl<PuzzleFlowLogger>(),
    ),
  );

  sl<PuzzleGenerationCoordinator>().warmUp();
}
