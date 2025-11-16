import 'package:courier_app/features/map/data/repositories/map_repository.dart';

import '../data/repositories/map_repository_impl.dart';
import '../../../core/di/services_locator.dart';
import '../presentation/cubit/map_cubit.dart';

void initMapDI() {
  // Register MapRepository
  sl.registerLazySingleton<MapRepository>(() => MapRepositoryImpl(dio: sl()));

  // Register MapCubit as Factory (new instance each time)
  sl.registerFactory<MapCubit>(() => MapCubit(sl<MapRepository>()));
}
