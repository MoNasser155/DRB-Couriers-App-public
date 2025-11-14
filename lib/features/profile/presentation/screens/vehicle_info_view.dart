import 'package:courier_app/core/widgets/custom_appbar.dart';
import 'package:flutter/material.dart';
import '../widgets/vehicle_info_body.dart';

class VehicleInfoView extends StatelessWidget {
  const VehicleInfoView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Vehicle Information', showBackButton: true),
      body: VehicleInfoBody(),
    );
  }
}
