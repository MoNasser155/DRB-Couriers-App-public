import 'package:courier_app/core/constants/app_assets.dart';
import 'package:courier_app/core/extensions/custom_sizedbox.dart';
import 'package:courier_app/core/theming/app_colors.dart';
import 'package:courier_app/core/theming/app_text_styles.dart';
import 'package:courier_app/features/home_view/presentations/widgets/devider.dart';
import 'package:courier_app/features/packages_screen/data/entities/package_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class LocationDetailsSection extends StatelessWidget {
  const LocationDetailsSection({super.key, required this.packageEntity});
  final PackageEntity packageEntity;

  @override
  Widget build(BuildContext context) {
    final dropOffAddress =
        packageEntity.dropOffLocation['address'] ?? 'No Address';
    final dropOffCity = packageEntity.dropOffLocation['city'] ?? '';

    final pickUpAddress =
        packageEntity.pickupLocation['address'] ?? 'No Address';
    final pickUpCity = packageEntity.pickupLocation['city'] ?? '';
    return Container(
      width: double.infinity.w,
      height: 180.h,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 20),
      decoration: BoxDecoration(
        shape: BoxShape.rectangle,
        color: Color(0xFF0f2e31),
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
                colorFilter: ColorFilter.mode(AppColors.white, BlendMode.srcIn),
              ),
              8.w.boxW,
              Text('Delivery route', style: AppTextStyles.avenir15Bold),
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
                    width: 2,
                    height: 40,
                    color: Colors.grey.withValues(alpha: 0.3),
                  ),
                ],
              ),
              8.w.boxW,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Pick up location',
                    style: AppTextStyles.avenir13Regular.copyWith(
                      color: AppColors.grey400,
                    ),
                  ),
                  8.h.boxH,
                  Text(
                    "$pickUpAddress, $pickUpCity",
                    style: AppTextStyles.avenir15Bold,
                  ),
                ],
              ),
            ],
          ),
          8.h.boxH,
          Devider(color: AppColors.grey400),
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
                    'Drop off location',
                    style: AppTextStyles.avenir13Regular.copyWith(
                      color: AppColors.grey400,
                    ),
                  ),
                  8.h.boxH,
                  Text(
                    "$dropOffAddress, $dropOffCity",
                    style: AppTextStyles.avenir15Bold,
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
