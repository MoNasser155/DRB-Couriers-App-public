import 'package:courier_app/features/home_view/presentations/widgets/home_screen_body.dart';
import 'package:courier_app/features/packages_screen/data/repos/package_repo.dart';
import 'package:courier_app/features/packages_screen/presentation/cubits/delete_package_cubit/delete_package_cubit.dart';
import 'package:courier_app/features/packages_screen/presentation/cubits/get_all_packages_cubit/get_all_packages_cubit.dart';
import 'package:courier_app/features/packages_screen/presentation/cubits/get_package_by_id/get_package_by_id_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../earnings_and_performance/data/repositories/earnings_repository.dart';
import '../../../earnings_and_performance/presentation/cubit/earnings_cubit.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.packageRepo,
    required this.earningsRepo,
    required this.courierId,
  });

  final PackageRepo packageRepo;
  final EarningsRepository earningsRepo;
  final String courierId;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create:
              (context) =>
                  GetAllPackagesCubit(packageRepo)
                    ..getAllPackages(courierId: courierId),
        ),
        BlocProvider(
          create:
              (context) =>
                  EarningsCubit(earningsRepo)..initRange(DateTime.now()),
        ),
        BlocProvider(create: (context) => DeletePackageCubit(packageRepo)),

        BlocProvider(create: (context) => GetPackageByIdCubit(packageRepo)),
      ],
      child: const Scaffold(body: SafeArea(child: HomeScreenBody())),
    );
  }
}
