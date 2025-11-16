import 'package:courier_app/core/routing/routes.dart';
import 'package:courier_app/features/auth/forget_password/presentation/forget_password_screen.dart';
import 'package:courier_app/features/auth/login/presentation/screens/login_screen.dart';
import 'package:courier_app/features/auth/sign_up/presentation/screens/sign_up_screen.dart';
import 'package:courier_app/features/home_view/presentations/screens/home_screen.dart';
import 'package:courier_app/features/main_view/presentation/screens/main_view_screen.dart';
import 'package:courier_app/features/notification_screen/presentation/screens/notification_screen.dart';
import 'package:courier_app/features/onboarding/screens/onboarding_screen.dart';
import 'package:courier_app/features/package_details/presentation/screens/package_details_screen.dart';
import 'package:courier_app/features/package_request/presentation/screens/package_request_screen.dart';
import 'package:courier_app/features/packages_screen/data/repos/package_repo_impl.dart';
import 'package:courier_app/features/packages_screen/presentation/screens/package_screen.dart';
import 'package:courier_app/features/profile/presentation/screens/change_password_screen.dart';
import 'package:courier_app/features/profile/presentation/screens/support_view.dart';
import 'package:courier_app/features/profile/presentation/screens/terms_and_conditions_screen.dart';
import 'package:courier_app/features/profile/presentation/screens/edit_profile_view.dart';
import 'package:courier_app/features/profile/presentation/screens/vehicle_info_view.dart';
import 'package:flutter/material.dart';
import '../../features/profile/presentation/screens/documents_view.dart';
import '../../features/profile/presentation/screens/edit_document_screen.dart';
import '../../features/profile/presentation/screens/profile_view.dart';
import '../../features/profile/presentation/screens/settings_view.dart';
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
      case Routes.homeScreen:
        return MaterialPageRoute(
          builder: (_) => HomeScreen(packageRepo: PackageRepoImpl()),
        );
      case Routes.packageDetailsScreen:
        return MaterialPageRoute(builder: (_) => const PackageDetailsScreen());
      case Routes.packageScreen:
        return MaterialPageRoute(
          builder: (_) => PackageScreen(packageRepo: PackageRepoImpl()),
        );

      case Routes.packageRequestScreen:
        return MaterialPageRoute(builder: (_) => const PackageRequestScreen());

      case Routes.notificationsScreen:
        return MaterialPageRoute(builder: (_) => const NotificationScreen());
      case Routes.registerScreen:
        return MaterialPageRoute(builder: (_) => const SignUpScreen());
      case Routes.forgetPasswordScreen:
        return MaterialPageRoute(builder: (_) => const ForgetPasswordScreen());
      case Routes.profileScreen:
        return MaterialPageRoute(builder: (_) => const ProfileView());
      case Routes.supportScreen:
        return MaterialPageRoute(builder: (_) => const SupportView());
      case Routes.settingsScreen:
        return MaterialPageRoute(builder: (_) => const SettingsView());
      case Routes.documentsScreen:
        return MaterialPageRoute(builder: (_) => const DocumentsView());
      case Routes.termsAndConditionsScreen:
        return MaterialPageRoute(
          builder: (_) => const TermsAndConditionsScreen(),
        );
      case Routes.changePasswordScreen:
        return MaterialPageRoute(builder: (_) => const ChangePasswordScreen());
      case Routes.editDocumentScreen:
        return MaterialPageRoute(
          builder: (_) {
            final title = settings.arguments as String;
            return EditDocumentScreen(title: title);
          },
        );
      case Routes.editProfileScreen:
        return MaterialPageRoute(builder: (_) => const EditProfileView());
      case Routes.vehicleInfoScreen:
        return MaterialPageRoute(builder: (_) => const VehicleInfoView());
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
