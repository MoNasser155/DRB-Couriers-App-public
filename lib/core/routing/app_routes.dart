import 'package:courier_app/core/routing/routes.dart';
import 'package:courier_app/features/onboarding/screens/onboarding_view.dart';
import 'package:courier_app/features/profile/presentation/screens/profile_view.dart';
import 'package:flutter/material.dart';

import '../languages/local_keys.g.dart';

class AppRoutes {
  static Route onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.onboardingScreen:
        return MaterialPageRoute(builder: (_) => const OnboardingView());

      case Routes.profileScreen:
        return MaterialPageRoute(builder: (_) => const ProfileView());

      default:
        return MaterialPageRoute(
          builder:
              (_) => Scaffold(
                body: Center(
                  child: Text(
                    '${LocaleKeys.noRouteDefinedFor} ${settings.name}',
                  ),
                ),
              ),
        );
    }
  }
}

//for easy localization (navigation key)
class AppNavigator {
  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();
}
