import 'package:courier_app/core/constants/app_assets.dart';
import 'package:courier_app/core/extensions/custom_sizedbox.dart';
import 'package:courier_app/core/theming/app_colors.dart';
import 'package:courier_app/core/theming/app_text_styles.dart';

import 'package:flutter/material.dart';
import 'package:flutter_rating/flutter_rating.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class CourierDetailsSection extends StatelessWidget {
  const CourierDetailsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          radius: 28.r,
          backgroundColor: AppColors.lightCyan,
          child: Text(
            'DE',
            style: AppTextStyles.avenir24Bold.copyWith(
              color: AppColors.grey500,
            ),
          ),
        ),
        8.w.boxW,
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Davidson Edgar',
              style: AppTextStyles.avenir16Regular.copyWith(
                color: AppColors.white,
              ),
            ),

            Text(
              '20 Deliveries',
              style: AppTextStyles.avenir12Regular.copyWith(
                color: AppColors.white,
              ),
            ),
            8.h.boxH,
            Row(
              children: [
                StarRating(rating: 4, size: 15),
                8.w.boxW,
                Text(
                  '4.1',
                  style: AppTextStyles.avenir12Regular.copyWith(
                    color: AppColors.white,
                  ),
                ),
              ],
            ),
          ],
        ),
        Spacer(),
        Container(
          width: 32.w,
          height: 32.h,
          decoration: BoxDecoration(
            color: AppColors.darkGray,
            shape: BoxShape.rectangle,
            borderRadius: BorderRadius.circular(4),
          ),
          child: Center(
            child: SvgPicture.asset(
              Assets.iconsMotorcycle,
              colorFilter: const ColorFilter.mode(
                AppColors.primaryColor,
                BlendMode.srcIn,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ListTile(
//       leading: const ListTileLeadingSection(),
//       title: const ListTileTitleSection(),
//       trailing: const ListTileTrailingSection(),
//     );
