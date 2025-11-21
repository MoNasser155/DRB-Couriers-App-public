import 'package:courier_app/core/di/services_locator.dart';
import 'package:courier_app/core/routing/routes.dart';
import 'package:courier_app/features/auth/forget_password/presentation/forget_password_screen.dart';
import 'package:courier_app/features/auth/login/presentation/screens/login_screen.dart';
import 'package:courier_app/features/auth/sign_up/presentation/screens/sign_up_screen.dart';
import 'package:courier_app/features/earnings_and_performance/data/repositories/earnings_repository_impl.dart';
import 'package:courier_app/features/home_view/presentations/screens/home_screen.dart';
import 'package:courier_app/features/earnings_and_performance/presentation/screens/earnings_screen.dart';
import 'package:courier_app/features/main_view/presentation/screens/main_view_screen.dart';
import 'package:courier_app/features/map/presentation/cubit/map_cubit.dart';
import 'package:courier_app/features/map/presentation/screens/drop_off_process_screen.dart';
import 'package:courier_app/features/map/presentation/screens/package_map_request_screen.dart';
import 'package:courier_app/features/notification_screen/presentation/screens/notification_screen.dart';
import 'package:courier_app/features/onboarding/screens/onboarding_screen.dart';
import 'package:courier_app/features/orders/presentation/screens/orders_screen.dart';
import 'package:courier_app/features/package_details/presentation/screens/package_details_screen.dart';
import 'package:courier_app/features/package_request/presentation/screens/package_request_screen.dart';
import 'package:courier_app/features/packages_screen/data/entities/package_entity.dart';
import 'package:courier_app/features/packages_screen/data/repos/package_repo_impl.dart';
import 'package:courier_app/features/packages_screen/presentation/screens/package_screen.dart';
import 'package:courier_app/features/payment/presentation/screens/payment_method_view.dart';
import 'package:courier_app/features/profile/presentation/edit_profile/screens/change_password_screen.dart';
import 'package:courier_app/features/profile/presentation/edit_vehicle/presentation/screens/vehicle_info_view.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../features/earnings_and_performance/data/models/earnings_summary_model.dart';
import '../../features/earnings_and_performance/presentation/screens/earinings_details_screen.dart';
import '../../features/profile/presentation/edit_profile/screens/edit_profile_view.dart';
import '../../features/profile/presentation/doucuments/presentations/screens/documents_view.dart';
import '../../features/profile/presentation/doucuments/presentations/screens/edit_document_screen.dart';
import '../../features/profile/presentation/main_profile/presentations/screens/profile_view.dart';
import '../../features/profile/presentation/main_profile/presentations/screens/terms_and_conditions_screen.dart';
import '../../features/profile/presentation/settings/presentation/screens/settings_view.dart';
import '../../features/profile/presentation/support/presentation/screens/support_ticket_screen.dart';
import '../../features/profile/presentation/support/presentation/screens/support_view.dart';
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
        final courierId = FirebaseAuth.instance.currentUser?.uid ?? '';
        return MaterialPageRoute(
          builder:
              (_) => HomeScreen(
                courierId: courierId,
                packageRepo: PackageRepoImpl(),
                earningsRepo: EarningsRepositoryImpl(),
              ),
        );
      case Routes.packageDetailsScreen:
        final packageEntity = settings.arguments as PackageEntity?;
        if (packageEntity != null) {
          return MaterialPageRoute(
            builder: (_) => PackageDetailsScreen(packageEntity: packageEntity),
          );
        }
        return MaterialPageRoute(
          builder:
              (_) => Scaffold(
                body: Center(child: Text('Package data is required')),
              ),
        );
      case Routes.packageScreen:
        final courierId = FirebaseAuth.instance.currentUser?.uid ?? '';
        return MaterialPageRoute(
          builder:
              (_) => PackageScreen(
                courierId: courierId,
                packageRepo: PackageRepoImpl(),
              ),
        );

      case Routes.packageRequestScreen:
        final packageEntity = settings.arguments as PackageEntity?;
        if (packageEntity != null) {
          return MaterialPageRoute(
            builder: (_) => PackageRequestScreen(packageEntity: packageEntity),
          );
        }
        return MaterialPageRoute(
          builder:
              (_) => Scaffold(
                body: Center(child: Text('Package data is required')),
              ),
        );

      case Routes.notificationsScreen:
        return MaterialPageRoute(builder: (_) => const NotificationScreen());
      case Routes.registerScreen:
        return MaterialPageRoute(builder: (_) => const SignUpScreen());
      case Routes.forgetPasswordScreen:
        return MaterialPageRoute(builder: (_) => const ForgetPasswordScreen());
      case Routes.profileScreen:
        return MaterialPageRoute(builder: (_) => const ProfileView());
      case Routes.earningsScreen:
        return MaterialPageRoute(builder: (_) => const EarningsScreen());
      case Routes.deliveryInProgressScreen:
        return MaterialPageRoute(builder: (_) => const DropOffProcessScreen());
      case Routes.ordersScreen:
        return MaterialPageRoute(builder: (_) => const OrdersScreen());
      case Routes.earningsDetailsScreen:
        final args = settings.arguments as Map<String, dynamic>?;
        if (args != null) {
          return MaterialPageRoute(
            builder:
                (_) => EarningsDetailsScreen(
                  startDate: args['startDate'] as DateTime,
                  endDate: args['endDate'] as DateTime,
                  currentBalance: args['currentBalance'] as double,
                  deliveries: args['deliveries'] as int,
                  readableTime: args['readableTime'] as String,
                  dailyEarnings: args['dailyEarnings'] as List<DailyEarnings>,
                ),
          );
        }
        return MaterialPageRoute(
          builder:
              (_) => Scaffold(
                body: Center(
                  child: Text('Invalid arguments for EarningsDetailsScreen'),
                ),
              ),
        );
      case Routes.mapRequestScreen:
        final packageEntity = settings.arguments as PackageEntity?;
        if (packageEntity != null) {
          return MaterialPageRoute(
            builder:
                (_) => BlocProvider(
                  create: (context) => sl<MapCubit>(),
                  child: PackageMapRequestScreen(packageEntity: packageEntity),
                ),
          );
        }
        return MaterialPageRoute(
          builder:
              (_) => Scaffold(
                body: Center(child: Text('Package data is required')),
              ),
        );

      case Routes.supportScreen:
        return MaterialPageRoute(builder: (_) => const SupportView());
      case Routes.sendTicket:
        return MaterialPageRoute(builder: (_) => const SupportScreen());
      case Routes.settingsScreen:
        return MaterialPageRoute(builder: (_) => const SettingsView());
      case Routes.paymentMethodsScreen:
        return MaterialPageRoute(builder: (_) => const PaymentMethodView());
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
