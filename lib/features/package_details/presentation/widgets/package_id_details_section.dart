import 'package:courier_app/core/constants/app_assets.dart';
import 'package:courier_app/core/extensions/custom_sizedbox.dart';
import 'package:courier_app/core/helpers/base_extensions/context/padding.dart';
import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:courier_app/core/theming/app_colors.dart';
import 'package:courier_app/features/packages_screen/data/entities/package_entity.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class PackageIdDetailsSection extends StatelessWidget {
  const PackageIdDetailsSection({super.key, required this.packageEntity});
  final PackageEntity packageEntity;

  @override
  Widget build(BuildContext context) {
    bool isFragile = packageEntity.isFragile;
    return Container(
      padding: context.symmetric(horizontal: 12, vertical: 20),
      width: double.infinity.w,
      height: 80.h,
      decoration: BoxDecoration(
        color: context.cardContainer,
        shape: BoxShape.rectangle,
        borderRadius: BorderRadius.circular(4.r),
      ),
      child: Row(
        children: [
          Container(
            width: 32.w,
            height: 32.h,
            decoration: BoxDecoration(
              color: context.secondaryContainer,
              shape: BoxShape.rectangle,
              borderRadius: BorderRadius.circular(4.r),
            ),
            child: Center(
              child: SvgPicture.asset(
                Assets.iconsPackages,
                width: 18.w,
                height: 18.h,
                colorFilter: const ColorFilter.mode(
                  AppColors.primaryColor,
                  BlendMode.srcIn,
                ),
              ),
            ),
          ),
          8.w.boxW,
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'packages.package_id'.tr(),
                style: context.textTheme.bodyMedium?.copyWith(
                  color: context.colorScheme.secondaryFixed,
                ),
              ),
              8.h.boxH,
              Text(
                packageEntity.packageId,
                style: context.textTheme.titleMedium?.copyWith(
                  color: context.colorScheme.onPrimary,
                ),
              ),
            ],
          ),
          Spacer(),
          isFragile
              ? Container(
                padding: context.symmetric(horizontal: 8, vertical: 6),

                decoration: BoxDecoration(
                  color: AppColors.red,
                  shape: BoxShape.rectangle,
                  borderRadius: BorderRadius.circular(4.r),
                ),
                child: Row(
                  children: [
                    SvgPicture.asset(
                      Assets.iconsWarning,
                      width: 10.w,
                      height: 10.h,
                      colorFilter: const ColorFilter.mode(
                        Colors.white,
                        BlendMode.srcIn,
                      ),
                    ),
                    4.w.boxW,
                    Text(
                      'packages.fragile'.tr(),
                      style: context.textTheme.bodyMedium?.copyWith(
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              )
              : Container(),
        ],
      ),
    );
  }
}
