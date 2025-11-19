import 'package:courier_app/core/routing/app_routes.dart';
import 'package:courier_app/core/routing/routes.dart';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'core/di/services_locator.dart';
import 'core/shared/global_theming_cubit.dart';
import 'core/theming/app_theme.dart';
import 'features/auth/data/repos/auth_repo.dart';

class CourierApp extends StatelessWidget {
  const CourierApp({super.key});
  String _getInitialRoute() {
    final authRepo = sl<AuthRepo>();
    final user = authRepo.getCurrentUser();
    final userId = user?.userId;

    return (userId != null && userId.isNotEmpty)
        ? Routes.mainView
        : Routes.onboardingScreen;
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<GlobalThemingCubit>(),
      child: ScreenUtilInit(
        designSize: const Size(375, 812),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) {
          return BlocBuilder<GlobalThemingCubit, GlobalThemingState>(
            buildWhen: (previous, current) {
              return previous.themeMode != current.themeMode;
            },
            builder: (context, state) {
              return MaterialApp(
                localizationsDelegates: context.localizationDelegates,
                supportedLocales: context.supportedLocales,
                locale: context.locale,
                navigatorKey: AppNavigator.navigatorKey,
                debugShowCheckedModeBanner: false,
                initialRoute: _getInitialRoute(),
                theme: AppTheme.lightTheme,
                darkTheme: AppTheme.darkTheme,
                themeMode: state.themeMode,
                onGenerateRoute: AppRoutes.onGenerateRoute,
              );
            },
          );
        },
      ),
    );
  }
}
