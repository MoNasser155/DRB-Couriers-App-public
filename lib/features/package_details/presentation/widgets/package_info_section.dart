import 'package:courier_app/core/constants/app_assets.dart';
import 'package:courier_app/core/extensions/custom_sizedbox.dart';
import 'package:courier_app/core/helpers/base_extensions/context/padding.dart';
import 'package:courier_app/core/theming/app_colors.dart';
import 'package:courier_app/core/theming/app_text_styles.dart';
import 'package:courier_app/features/home_view/presentations/widgets/devider.dart';
import 'package:courier_app/features/packages_screen/data/entities/package_entity.dart';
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
      height: 240.h,
      decoration: BoxDecoration(
        color: Color(0xFF0f2e31),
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
                colorFilter: ColorFilter.mode(AppColors.white, BlendMode.srcIn),
              ),
              8.w.boxW,
              Text('Package information', style: AppTextStyles.avenir15Bold),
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
                  AppColors.grey400,
                  BlendMode.srcIn,
                ),
              ),
              8.w.boxW,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'content',
                    style: AppTextStyles.avenir13Regular.copyWith(
                      color: AppColors.grey400,
                    ),
                  ),
                  8.h.boxH,
                  Text(
                    packageEntity.packageContent,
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
              Icon(
                FontAwesomeIcons.ruler,
                color: AppColors.grey400,
                size: 20.sp,
              ),
              8.w.boxW,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'size',
                    style: AppTextStyles.avenir13Regular.copyWith(
                      color: AppColors.grey400,
                    ),
                  ),
                  8.h.boxH,
                  Text(packageEntity.size, style: AppTextStyles.avenir15Bold),
                ],
              ),
            ],
          ),
          8.h.boxH,
          Devider(color: AppColors.grey400),
          8.h.boxH,
          Row(
            children: [
              Icon(
                FontAwesomeIcons.weightHanging,
                color: AppColors.grey400,
                size: 20.sp,
              ),
              8.w.boxW,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'weight',
                    style: AppTextStyles.avenir13Regular.copyWith(
                      color: AppColors.grey400,
                    ),
                  ),
                  8.h.boxH,
                  Text(packageEntity.weight, style: AppTextStyles.avenir15Bold),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
