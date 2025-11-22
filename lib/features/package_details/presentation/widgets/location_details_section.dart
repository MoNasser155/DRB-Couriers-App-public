import 'package:courier_app/core/constants/app_assets.dart';
import 'package:courier_app/core/extensions/custom_sizedbox.dart';
import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:courier_app/core/theming/app_colors.dart';
import 'package:courier_app/features/home_view/presentations/widgets/devider.dart';
import 'package:courier_app/features/packages_screen/data/entities/package_entity.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class LocationDetailsSection extends StatelessWidget {
  const LocationDetailsSection({super.key, required this.packageEntity});
  final PackageEntity packageEntity;

  @override
  Widget build(BuildContext context) {
    final dropOffAddress =
        packageEntity.dropOffLocation['address'] ?? 'packages.no_address'.tr();
    final dropOffCity = packageEntity.dropOffLocation['city'] ?? '';

    final pickUpAddress =
        packageEntity.pickupLocation['address'] ?? 'packages.no_address'.tr();
    final pickUpCity = packageEntity.pickupLocation['city'] ?? '';
    return Container(
      width: double.infinity.w,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 20),
      decoration: BoxDecoration(
        shape: BoxShape.rectangle,
        color: context.cardContainer,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Column(
        children: [
          Row(
            children: [
              SvgPicture.asset(
                Assets.iconsLocation,
                width: 20.w,
                height: 20.h,
                colorFilter: ColorFilter.mode(
                  AppColors.primaryColor,
                  BlendMode.srcIn,
                ),
              ),
              8.w.boxW,
              Text(
                'packages.delivery_route'.tr(),
                style: context.textTheme.titleMedium?.copyWith(
                  color: context.colorScheme.onPrimary,
                ),
              ),
            ],
          ),
          8.h.boxH,
          Row(
            children: [
              Column(
                children: [
                  Container(
                    width: 12,
                    height: 12,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.primaryColor,
                    ),
                  ),
                  Container(
                    width: 1.5,
                    height: 40,
                    color: AppColors.primaryColor,
                  ),
                ],
              ),
              8.w.boxW,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'packages.pick_up_location'.tr(),
                    style: context.textTheme.titleMedium?.copyWith(
                      color: context.colorScheme.secondaryFixed,
                      fontSize: 13.sp,
                    ),
                  ),
                  8.h.boxH,
                  Text(
                    "$pickUpAddress, $pickUpCity",
                    style: context.textTheme.titleSmall!.copyWith(
                      color: context.colorScheme.onPrimary,
                    ),
                  ),
                ],
              ),
            ],
          ),
          8.h.boxH,
          Devider(color: AppColors.primaryColor),
          8.h.boxH,
          Row(
            children: [
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.salmon,
                ),
              ),
              8.w.boxW,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'packages.drop_off_location'.tr(),
                    style: context.textTheme.titleMedium?.copyWith(
                      color: context.colorScheme.secondaryFixed,
                      fontSize: 13.sp,
                    ),
                  ),
                  8.h.boxH,
                  Text(
                    "$dropOffAddress, $dropOffCity",
                    style: context.textTheme.titleSmall!.copyWith(
                      color: context.colorScheme.onPrimary,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
