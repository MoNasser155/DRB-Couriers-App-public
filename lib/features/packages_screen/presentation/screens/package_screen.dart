import 'package:courier_app/features/packages_screen/data/repos/package_repo.dart';
import 'package:courier_app/features/packages_screen/presentation/cubits/delete_package_cubit/delete_package_cubit.dart';
import 'package:courier_app/features/packages_screen/presentation/cubits/get_all_packages_cubit/get_all_packages_cubit.dart';
import 'package:courier_app/features/packages_screen/presentation/widgets/package_screen_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PackageScreen extends StatelessWidget {
  const PackageScreen({
    super.key,
    required this.packageRepo,
    required this.courierId,
  });
  final PackageRepo packageRepo;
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
        BlocProvider(create: (context) => DeletePackageCubit(packageRepo)),
      ],
      child: Scaffold(body: SafeArea(child: PackageScreenBody())),
    );
  }
}
