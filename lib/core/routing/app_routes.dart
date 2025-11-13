import 'package:courier_app/core/routing/routes.dart';
import 'package:courier_app/features/auth/forget_password/presentation/forget_password_screen.dart';
import 'package:courier_app/features/auth/login/presentation/login_screen.dart';
import 'package:courier_app/features/auth/sign_up/presentation/screens/sign_up_screen.dart';
import 'package:courier_app/features/main_view/presentation/screens/main_view_screen.dart';
import 'package:courier_app/features/onboarding/screens/onboarding_screen.dart';
import 'package:flutter/material.dart';
import '../languages/local_keys.g.dart';

class AppRoutes {
  static Route onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.onboardingScreen:
        return MaterialPageRoute(builder: (_) => const OnboardingScreen());
      case Routes.loginScreen:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case Routes.mainView:
        return MaterialPageRoute(builder: (_) => const MainViewScreen());
      case Routes.registerScreen:
        return MaterialPageRoute(builder: (_) => const SignUpScreen());
      case Routes.forgetPasswordScreen:
        return MaterialPageRoute(builder: (_) => const ForgetPasswordScreen());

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
