import '../../core/di/services_locator.dart';
import 'data/repos/auth_repo.dart';
import 'forget_password/presentation/cubits/cubit/reset_passsword_cubit.dart';
import 'login/presentation/cubits/cubit/login_cubit.dart';
import 'sign_up/presentation/cubits/cubit/sign_up_cubit.dart';

initAuthDI() {
  //repos
  sl.registerLazySingleton<AuthRepo>(() => AuthRepoImpl());
  // cubits
  sl.registerFactory<SignUpCubit>(() => SignUpCubit());
  sl.registerFactory<LoginCubit>(() => LoginCubit());
  sl.registerFactory<ResetPassswordCubit>(() => ResetPassswordCubit());
}
