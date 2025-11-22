import 'package:courier_app/core/extensions/custom_sizedbox.dart';
import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:courier_app/core/helpers/helper_methods/spacing.dart';
import 'package:courier_app/core/routing/routes.dart';
import 'package:courier_app/features/packages_screen/data/entities/package_entity.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theming/app_colors.dart';

class LocationDetails extends StatelessWidget {
  const LocationDetails({super.key, required this.packageEntity});
  final PackageEntity packageEntity;

  @override
  Widget build(BuildContext context) {
    final dropOffAddress =
        packageEntity.dropOffLocation['address'] ?? 'packages.no_address'.tr();
    final dropOffCity = packageEntity.dropOffLocation['city'] ?? '';

    final pickUpAddress =
        packageEntity.pickupLocation['address'] ?? 'packages.no_address'.tr();
    final pickUpCity = packageEntity.pickupLocation['city'] ?? '';

    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'packages.pickup_location'.tr(),
                style: context.textTheme.titleMedium!.copyWith(
                  color: context.colorScheme.onPrimary,
                ),
              ),

              GestureDetector(
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    Routes.mapRequestScreen,
                    arguments: packageEntity,
                  );
                },
                child: Text(
                  'packages.view_on_map'.tr(),
                  style: context.textTheme.bodyMedium!.copyWith(
                    color: AppColors.primaryColor,
                    decoration: TextDecoration.underline,
                    decorationColor: AppColors.primaryColor,
                  ),
                ),
              ),
            ],
          ),
          8.h.boxH,
          Text(
            "$pickUpAddress, $pickUpCity",
            style: context.textTheme.bodyMedium,
          ),
          verticalSpace(12),
          Text(
            'packages.delivery_location'.tr(),
            style: context.textTheme.titleMedium!.copyWith(
              color: context.colorScheme.onPrimary,
            ),
          ),
          8.h.boxH,
          Text(
            "$dropOffAddress, $dropOffCity",
            style: context.textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}
