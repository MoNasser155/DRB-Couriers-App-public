import 'package:courier_app/core/helpers/base_extensions/context/padding.dart';
import 'package:courier_app/core/helpers/helper_methods/spacing.dart';
import 'package:courier_app/features/package_details/presentation/widgets/location_details_section.dart';

import 'package:courier_app/features/package_details/presentation/widgets/package_id_details_section.dart';
import 'package:courier_app/features/package_details/presentation/widgets/package_info_section.dart';
import 'package:courier_app/features/package_details/presentation/widgets/payment_info_section.dart';
import 'package:courier_app/features/package_details/presentation/widgets/receiver_info_section.dart';
import 'package:flutter/material.dart';

class PackageDetailsScreenBody extends StatelessWidget {
  const PackageDetailsScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: context.symmetric(horizontal: 12, vertical: 20),
      child: SingleChildScrollView(
        child: Column(
          children: [
            PackageIdDetailsSection(),
            verticalSpace(12),
            PackageInfoSection(),
            verticalSpace(12),
            ReceiverInfoSection(),
            verticalSpace(12),
            LocationDetailsSection(),
            verticalSpace(12),
            PaymentInfoSection(),
            verticalSpace(kBottomNavigationBarHeight * 1.7),
          ],
        ),
      ),
    );
  }
}
