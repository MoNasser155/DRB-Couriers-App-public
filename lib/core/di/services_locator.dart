
import 'package:get_it/get_it.dart';
import '../../features/auth/sign_up/di.dart';
import '../../features/main_view/presentation/cubits/cubit/main_view_cubit.dart';

final sl = GetIt.instance;

setupGetIt() {
  initSharedDebendencies();
  initSignUpDI();
}

initSharedDebendencies() {
  sl.registerFactory<MainViewCubit>(() => MainViewCubit());
}
