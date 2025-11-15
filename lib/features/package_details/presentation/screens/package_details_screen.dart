import 'package:courier_app/features/package_details/presentation/widgets/package_details_screen_body.dart';
import 'package:flutter/material.dart';

class PackageDetailsScreen extends StatelessWidget {
  const PackageDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: const SafeArea(child: PackageDetailsScreenBody()));
  }
}
