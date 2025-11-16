import 'package:courier_app/features/packages_screen/data/repos/package_repo.dart';
import 'package:courier_app/features/packages_screen/presentation/cubits/get_all_packages_cubit/get_all_packages_cubit.dart';
import 'package:courier_app/features/packages_screen/presentation/widgets/package_screen_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PackageScreen extends StatelessWidget {
  const PackageScreen({super.key, required this.packageRepo});
  final PackageRepo packageRepo;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GetAllPackagesCubit(packageRepo)..getAllPackages(),
      child: Scaffold(body: SafeArea(child: PackageScreenBody())),
    );
  }
}
