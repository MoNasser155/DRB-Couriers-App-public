import 'package:courier_app/core/constants/app_assets.dart';
import 'package:courier_app/core/extensions/custom_sizedbox.dart';
import 'package:courier_app/core/helpers/base_extensions/context/padding.dart';
import 'package:courier_app/core/theming/app_colors.dart';
import 'package:courier_app/core/theming/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class PackageIdDetailsSection extends StatelessWidget {
  const PackageIdDetailsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: context.symmetric(horizontal: 12, vertical: 20),
      width: double.infinity.w,
      height: 80.h,
      decoration: BoxDecoration(
        color: Color(0xFF0f2e31),
        shape: BoxShape.rectangle,
        borderRadius: BorderRadius.circular(4.r),
      ),
      child: Row(
        children: [
          Container(
            width: 32.w,
            height: 32.h,
            decoration: BoxDecoration(
              color: Color(0xff0d3d3b),
              shape: BoxShape.rectangle,
              borderRadius: BorderRadius.circular(4.r),
            ),
            child: Center(
              child: SvgPicture.asset(
                Assets.iconsPackages,
                width: 18.w,
                height: 18.h,
                colorFilter: const ColorFilter.mode(
                  Color(0xff00c896),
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
                'Package ID',
                style: AppTextStyles.avenir13Regular.copyWith(
                  color: AppColors.grey500,
                ),
              ),
              8.h.boxH,
              Text('PKG-2024-11-14-0847', style: AppTextStyles.avenir15Bold),
            ],
          ),
          Spacer(),
          Container(
            padding: context.symmetric(horizontal: 4, vertical: 4),
            width: 60.w,
            height: 20.h,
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
                Text('fragile', style: AppTextStyles.avenir12Medium),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
