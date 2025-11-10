import 'package:get_it/get_it.dart';

import '../../shared/global_theming_cubit.dart';

final sl = GetIt.instance;
Future<void> setupGetIt() async {
  // Themeing
  sl.registerLazySingleton(() => GlobalThemingCubit());
}
