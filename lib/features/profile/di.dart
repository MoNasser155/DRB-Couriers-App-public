import 'package:get_it/get_it.dart';
import 'data/repos/profile_impl.dart';
import 'data/repos/profile_repo.dart';
import 'presentation/settings/presentation/cubit/settings_cubit.dart';
import 'presentation/edit_profile/cubits/profile_cubit.dart';
import 'presentation/edit_profile/cubits/change_password_cubit.dart';

void setupProfileDependencies() {
  final sl = GetIt.instance;

  // Repository
  sl.registerLazySingleton<ProfileRepo>(() => ProfileRepoImpl());

  // Cubits
  sl.registerFactory<SettingsCubit>(() => SettingsCubit());
  sl.registerFactory<ProfileCubit>(() => ProfileCubit());
  sl.registerFactory<ChangePasswordCubit>(() => ChangePasswordCubit());
}
