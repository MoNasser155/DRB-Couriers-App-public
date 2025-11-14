import 'package:courier_app/core/extensions/custom_sizedbox.dart';
import 'package:courier_app/core/helpers/helper_methods/spacing.dart';
import 'package:courier_app/core/theming/app_colors.dart';
import 'package:courier_app/core/theming/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LocationDetails extends StatelessWidget {
  const LocationDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Pickup Location', style: AppTextStyles.avenir15Bold),

              Text(
                'View on map',
                style: AppTextStyles.avenir15Medium.copyWith(
                  color: AppColors.primaryColor,
                  decoration: TextDecoration.underline,
                  decorationColor: AppColors.primaryColor,
                ),
              ),
            ],
          ),
          8.h.boxH,
          Text('32 Samwell Sq, Chevron', style: AppTextStyles.avenir14Regular),
          verticalSpace(12),
          Text('Delivery Location', style: AppTextStyles.avenir15Bold),
          8.h.boxH,
          Text(
            '21b, Karimu Kotun Street, Victoria \n Island',
            style: AppTextStyles.avenir14Regular,
          ),
        ],
      ),
    );
  }
}
