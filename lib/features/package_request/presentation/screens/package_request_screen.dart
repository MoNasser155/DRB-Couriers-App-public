import 'package:courier_app/features/package_request/presentation/widgets/package_request_screen_body.dart';
import 'package:flutter/material.dart';
import '../../../../core/widgets/custom_appbar.dart';

class PackageRequestScreen extends StatelessWidget {
  const PackageRequestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Package Request', showBackButton: true),
      body: SafeArea(child: PackageRequestScreenBody()),
    );
  }
}
