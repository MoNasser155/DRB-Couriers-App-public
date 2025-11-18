import 'package:courier_app/core/helpers/base_extensions/context/padding.dart';
import 'package:courier_app/core/helpers/helper_methods/spacing.dart';
import 'package:courier_app/features/package_request/presentation/widgets/buttons_section.dart';
import 'package:courier_app/features/package_request/presentation/widgets/content_section.dart';

import 'package:courier_app/features/package_request/presentation/widgets/courier_details_section.dart';
import 'package:courier_app/features/package_request/presentation/widgets/images_section.dart';
import 'package:courier_app/features/package_request/presentation/widgets/location_section.dart';
import 'package:courier_app/features/package_request/presentation/widgets/payment_details_section.dart';
import 'package:courier_app/features/package_request/presentation/widgets/receipient_section.dart';
import 'package:courier_app/features/packages_screen/data/entities/package_entity.dart';
import 'package:flutter/material.dart';

class PackageRequestScreenBody extends StatelessWidget {
  const PackageRequestScreenBody({super.key, required this.packageEntity});
  final PackageEntity packageEntity;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: context.symmetric(horizontal: 20, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CourierDetailsSection(),
          verticalSpace(12),
          LocationSection(packageEntity: packageEntity),
          verticalSpace(24),
          ContentSection(packageEntity: packageEntity),
          verticalSpace(24),
          ReceipientSection(packageEntity: packageEntity),
          verticalSpace(24),
          PaymentDetailsSection(packageEntity: packageEntity),
          verticalSpace(24),
          ImagesSection(),
          Spacer(flex: 3),
          ButtonsSection(packageEntity: packageEntity),
          Spacer(flex: 1),
          verticalSpace(kBottomNavigationBarHeight * 1.7),
        ],
      ),
    );
  }
}
