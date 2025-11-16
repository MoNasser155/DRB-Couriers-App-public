import 'dart:developer';

import 'package:courier_app/features/home_view/presentations/widgets/home_screen_body.dart';
import 'package:courier_app/features/packages_screen/data/repos/package_repo.dart';
import 'package:courier_app/features/packages_screen/presentation/cubits/get_all_packages_cubit/get_all_packages_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/data_source/local/shared.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.packageRepo});
  final PackageRepo packageRepo;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GetAllPackagesCubit(packageRepo)..getAllPackages(),
      child: Scaffold(body: const SafeArea(child: HomeScreenBody())),
    );
  }
}
