import 'package:flutter/material.dart';

class Routes {
  static const String onboardingName = '/onboarding';
  static const String homeName = '/home';
  static const String profileName = '/profile';
  static const String loginName = '/login';
  static const String registerName = '/register';
}

class AppRoutes {
  static Route onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.onboardingName:
        return MaterialPageRoute(builder: (_) => const Scaffold());

      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('No Route Defined for ${settings.name}')),
          ),
        );
    }
  }
}
