import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';
import '../../features/auth/sign_up/di.dart';
import '../../features/main_view/presentation/cubits/cubit/main_view_cubit.dart';
import '../../features/map/di/map_di.dart';
import '../data_source/remote/dio_factory.dart';

final sl = GetIt.instance;

setupGetIt() {
  initSharedDebendencies();
  initSignUpDI();
  initMapDI();
}

initSharedDebendencies() {
  // Register Dio instance using DioFactory
  sl.registerLazySingleton<Dio>(() => DioFactory.createDio());

  // Register other shared dependencies
  sl.registerFactory<MainViewCubit>(() => MainViewCubit());
}
