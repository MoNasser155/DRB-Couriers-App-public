import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';
import '../../features/auth/di.dart';
import '../../features/profile/di.dart';
import '../../features/main_view/presentation/cubits/cubit/main_view_cubit.dart';
import '../../features/map/di/map_di.dart';
import '../data_source/remote/dio_factory.dart';
import '../shared/global_theming_cubit.dart';

final sl = GetIt.instance;

setupGetIt() {
  initSharedDebendencies();
  initAuthDI();
  initMapDI();
  setupProfileDependencies();
}

initSharedDebendencies() {
  // Register Dio instance using DioFactory
  sl.registerLazySingleton<Dio>(() => DioFactory.createDio());

  // Register other shared dependencies
  sl.registerFactory<MainViewCubit>(() => MainViewCubit());
  sl.registerFactory<GlobalThemingCubit>(() => GlobalThemingCubit());
}
