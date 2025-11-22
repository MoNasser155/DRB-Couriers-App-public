import 'package:courier_app/core/constants/app_assets.dart';
import 'package:courier_app/core/extensions/custom_sizedbox.dart';
import 'package:courier_app/core/helpers/base_extensions/context/padding.dart';
import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:courier_app/core/theming/app_colors.dart';
import 'package:courier_app/features/home_view/presentations/widgets/devider.dart';
import 'package:courier_app/features/packages_screen/data/entities/package_entity.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class PackageInfoSection extends StatelessWidget {
  const PackageInfoSection({super.key, required this.packageEntity});
  final PackageEntity packageEntity;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: context.symmetric(horizontal: 12, vertical: 20),
      width: double.infinity.w,

      decoration: BoxDecoration(
        color: context.cardContainer,
        shape: BoxShape.rectangle,
        borderRadius: BorderRadius.circular(4.r),
      ),
      child: Column(
        children: [
          Row(
            children: [
              SvgPicture.asset(
                Assets.iconsPackages,
                width: 20.w,
                height: 20.h,
                colorFilter: ColorFilter.mode(
                  AppColors.primaryColor,
                  BlendMode.srcIn,
                ),
              ),
              8.w.boxW,
              Text(
                'packages.package_information'.tr(),
                style: context.textTheme.titleMedium?.copyWith(
                  color: context.colorScheme.onPrimary,
                ),
              ),
            ],
          ),
          8.h.boxH,
          Row(
            children: [
              SvgPicture.asset(
                Assets.iconsPackages,
                width: 20.w,
                height: 20.h,
                colorFilter: ColorFilter.mode(
                  AppColors.primaryColor,
                  BlendMode.srcIn,
                ),
              ),
              8.w.boxW,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'packages.content'.tr(),
                    style: context.textTheme.titleMedium?.copyWith(
                      color: context.colorScheme.secondaryFixed,
                      fontSize: 13.sp,
                    ),
                  ),
                  8.h.boxH,
                  Text(
                    packageEntity.packageContent,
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
              Icon(
                FontAwesomeIcons.ruler,
                color: AppColors.primaryColor,
                size: 20.sp,
              ),
              8.w.boxW,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'packages.size'.tr(),
                    style: context.textTheme.titleMedium?.copyWith(
                      color: context.colorScheme.secondaryFixed,
                      fontSize: 13.sp,
                    ),
                  ),
                  8.h.boxH,
                  Text(
                    packageEntity.size,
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
              Icon(
                FontAwesomeIcons.weightHanging,
                color: AppColors.primaryColor,
                size: 20.sp,
              ),
              8.w.boxW,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'packages.weight'.tr(),
                    style: context.textTheme.titleMedium?.copyWith(
                      color: context.colorScheme.secondaryFixed,
                      fontSize: 13.sp,
                    ),
                  ),
                  8.h.boxH,
                  Text(
                    packageEntity.weight,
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
