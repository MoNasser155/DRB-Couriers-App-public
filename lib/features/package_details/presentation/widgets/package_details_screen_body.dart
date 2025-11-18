import 'package:courier_app/core/helpers/base_extensions/context/padding.dart';
import 'package:courier_app/core/helpers/helper_methods/spacing.dart';
import 'package:courier_app/features/package_details/presentation/widgets/location_details_section.dart';

import 'package:courier_app/features/package_details/presentation/widgets/package_id_details_section.dart';
import 'package:courier_app/features/package_details/presentation/widgets/package_info_section.dart';
import 'package:courier_app/features/package_details/presentation/widgets/payment_info_section.dart';
import 'package:courier_app/features/package_details/presentation/widgets/receiver_info_section.dart';
import 'package:courier_app/features/packages_screen/data/entities/package_entity.dart';
import 'package:flutter/material.dart';

class PackageDetailsScreenBody extends StatelessWidget {
  const PackageDetailsScreenBody({super.key, required this.packageEntity});
  final PackageEntity packageEntity;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: context.symmetric(horizontal: 12, vertical: 20),
      child: SingleChildScrollView(
        child: Column(
          children: [
            PackageIdDetailsSection(packageEntity: packageEntity),
            verticalSpace(12),
            PackageInfoSection(packageEntity: packageEntity),
            verticalSpace(12),
            ReceiverInfoSection(packageEntity: packageEntity),
            verticalSpace(12),
            LocationDetailsSection(packageEntity: packageEntity),
            verticalSpace(12),
            PaymentInfoSection(packageEntity: packageEntity),
            verticalSpace(kBottomNavigationBarHeight * 1.7),
          ],
        ),
      ),
    );
  }
}
