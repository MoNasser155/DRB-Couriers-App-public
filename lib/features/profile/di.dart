import 'package:get_it/get_it.dart';
import 'data/repos/profile_impl.dart';
import 'data/repos/profile_repo.dart';

void setupProfileDependencies() {
  final sl = GetIt.instance;

  // Repository
  sl.registerLazySingleton<ProfileRepo>(() => ProfileRepoImpl());
}
