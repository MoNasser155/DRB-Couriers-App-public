import 'package:courier_app/features/packages_screen/presentation/widgets/package_screen_body.dart';
import 'package:flutter/material.dart';

class PackageScreen extends StatelessWidget {
  const PackageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: SafeArea(child: PackageScreenBody()));
  }
}
