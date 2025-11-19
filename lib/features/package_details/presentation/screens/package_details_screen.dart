import 'package:courier_app/features/package_details/presentation/widgets/package_details_screen_body.dart';
import 'package:courier_app/features/packages_screen/data/entities/package_entity.dart';
import 'package:flutter/material.dart';

class PackageDetailsScreen extends StatelessWidget {
  const PackageDetailsScreen({super.key, required this.packageEntity});
  final PackageEntity packageEntity;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: PackageDetailsScreenBody(packageEntity: packageEntity),
      ),
    );
  }
}
