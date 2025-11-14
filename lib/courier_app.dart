import 'package:courier_app/core/routing/app_routes.dart';
import 'package:courier_app/core/routing/routes.dart';
import 'package:courier_app/core/theming/app_themes.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'core/theming/app_themes.dart';

class CourierApp extends StatelessWidget {
  const CourierApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          localizationsDelegates: context.localizationDelegates,
          supportedLocales: context.supportedLocales,
          locale: context.locale,
          navigatorKey: AppNavigator.navigatorKey,
          debugShowCheckedModeBanner: false,
          initialRoute: Routes.mainView,
          theme: AppTheme.darkTheme,
          onGenerateRoute: AppRoutes.onGenerateRoute,
        );
      },
    );
  }
}
