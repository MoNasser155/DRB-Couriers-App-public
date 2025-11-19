import 'package:get_it/get_it.dart';
import 'data/repos/profile_impl.dart';
import 'data/repos/profile_repo.dart';
import 'data/repos/support_repo.dart';
import 'data/repos/support_repo_impl.dart';
import 'presentation/settings/presentation/cubit/settings_cubit.dart';
import 'presentation/edit_profile/cubits/profile_cubit.dart';
import 'presentation/edit_profile/cubits/change_password_cubit.dart';
import 'presentation/support/presentation/cubit/support_cubit.dart';

void setupProfileDependencies() {
  final sl = GetIt.instance;

  // Repositories
  sl.registerLazySingleton<ProfileRepo>(() => ProfileRepoImpl());
  sl.registerLazySingleton<SupportRepo>(() => SupportRepoImpl());

  // Cubits
  sl.registerFactory<SettingsCubit>(() => SettingsCubit());
  sl.registerFactory<ProfileCubit>(() => ProfileCubit());
  sl.registerFactory<ChangePasswordCubit>(() => ChangePasswordCubit());
  sl.registerFactory<SupportCubit>(() => SupportCubit());
}
