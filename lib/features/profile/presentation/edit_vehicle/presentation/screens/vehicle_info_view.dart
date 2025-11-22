import 'package:courier_app/core/widgets/custom_appbar.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubits/vehicle_cubit.dart';
import '../widgets/vehicle_info_body.dart';

class VehicleInfoView extends StatelessWidget {
  const VehicleInfoView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => VehicleCubit(),
      child: Scaffold(
        appBar: CustomAppBar(
          title: 'profile.vehicle_information'.tr(),
          showBackButton: true,
        ),
        body: const VehicleInfoBody(),
      ),
    );
  }
}
