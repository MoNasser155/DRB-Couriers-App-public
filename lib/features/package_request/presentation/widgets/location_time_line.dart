import 'package:courier_app/core/constants/app_assets.dart';
import 'package:courier_app/core/extensions/custom_sizedbox.dart';
import 'package:courier_app/core/theming/app_colors.dart';
import 'package:courier_app/features/package_request/presentation/widgets/dots_container.dart';
import 'package:courier_app/features/package_request/presentation/widgets/outlined_dots_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class LocationTimeLine extends StatelessWidget {
  const LocationTimeLine({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SvgPicture.asset(
          Assets.iconsLocation,
          height: 16.h,

          colorFilter: const ColorFilter.mode(AppColors.red, BlendMode.srcIn),
        ),
        8.h.boxH,
        DotsContainer(color: AppColors.primaryColor),
        8.h.boxH,
        DotsContainer(color: AppColors.primaryColor),
        8.h.boxH,
        DotsContainer(color: AppColors.primaryColor),
        8.h.boxH,
        Stack(
          alignment: Alignment.center,
          children: [
            OutlinedDotsContainer(color: AppColors.primaryColor),

            DotsContainer(color: AppColors.primaryColor),
          ],
        ),

        8.h.boxH,
        DotsContainer(color: AppColors.white),
        8.h.boxH,
        DotsContainer(color: AppColors.white),
        8.h.boxH,
        OutlinedDotsContainer(color: AppColors.grey600, width: 4.w),
      ],
    );
  }
}
