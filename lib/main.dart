import 'package:courier_app/core/data_source/local/shared.dart';
import 'package:courier_app/core/di/services_locator.dart';
import 'package:courier_app/courier_app.dart';
import 'package:courier_app/features/packages_screen/data/repos/package_repo_impl.dart';
import 'package:courier_app/features/packages_screen/presentation/cubits/add_package_cubit/add_package_cubit.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'core/shared/observers/bloc_observer.dart';
import 'core/languages/languages.dart';
import 'firebase_options.dart';

void main() async {
  Bloc.observer = MyBlocObserver();
  WidgetsFlutterBinding.ensureInitialized();
  await setupGetIt();
  await Future.wait([
    Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform),
    EasyLocalization.ensureInitialized(),
    ScreenUtil.ensureScreenSize(),
    CacheStorage.init(),
  ]);
  final addCubit = AddPackageCubit(PackageRepoImpl());
  await addCubit.addPackage();
  runApp(
    EasyLocalization(
      supportedLocales: Languages.supportedLocales,
      path: 'assets/translations',
      fallbackLocale: const Locale('ar'),
      startLocale: const Locale('en'),
      saveLocale: true,
      child: const CourierApp(),
    ),
  );
}
