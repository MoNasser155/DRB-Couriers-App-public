import 'package:courier_app/core/routes/routes.dart';
import 'package:flutter/material.dart';

import '../languages/local_keys.g.dart';

class AppRoutes {
  static Route onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.onboardingName:
        return MaterialPageRoute(builder: (_) => const Scaffold());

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
