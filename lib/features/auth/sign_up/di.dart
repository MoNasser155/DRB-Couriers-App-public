import '../../../core/di/services_locator.dart';
import 'presentation/cubits/cubit/sign_up_cubit.dart';

initSignUpDI() {
  // cubits
  sl.registerFactory<SignUpCubit>(() => SignUpCubit());
}
