import 'package:get_it/get_it.dart';

import '../blocs/global_theming_cubit.dart';

final sl = GetIt.instance;
Future<void> setup() async {
  sl.registerLazySingleton(() => GlobalThemingCubit());
}
