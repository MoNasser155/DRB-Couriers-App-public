import 'package:courier_app/core/widgets/custom_appbar.dart';
import 'package:courier_app/features/package_request/presentation/widgets/package_request_screen_body.dart';
import 'package:courier_app/features/packages_screen/data/entities/package_entity.dart';
import 'package:courier_app/features/packages_screen/presentation/cubits/delete_package_cubit/delete_package_cubit.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:courier_app/features/packages_screen/data/repos/package_repo_impl.dart';

class PackageRequestScreen extends StatelessWidget {
  const PackageRequestScreen({super.key, required this.packageEntity});
  final PackageEntity packageEntity;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => DeletePackageCubit(PackageRepoImpl()),
      child: Scaffold(
        appBar: CustomAppBar(
          title: 'packages.package_request'.tr(),
          showBackButton: true,
        ),
        body: SafeArea(
          child: PackageRequestScreenBody(packageEntity: packageEntity),
        ),
      ),
    );
  }
}
