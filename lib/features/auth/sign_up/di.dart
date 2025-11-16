import '../../../core/di/services_locator.dart';
import '../data/repos/auth_repo.dart';
import '../login/presentation/cubits/cubit/login_cubit.dart';
import 'presentation/cubits/cubit/sign_up_cubit.dart';

initSignUpDI() {
  //repos 
  sl.registerLazySingleton<AuthRepo>(()=> AuthRepoImpl());
  // cubits
  sl.registerFactory<SignUpCubit>(() => SignUpCubit());
  sl.registerFactory<LoginCubit>(() => LoginCubit());
}
