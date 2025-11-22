import 'package:courier_app/core/extensions/custom_sizedbox.dart';
import 'package:courier_app/core/helpers/base_extensions/context/padding.dart';
import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:courier_app/core/theming/app_colors.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ImagesSection extends StatelessWidget {
  const ImagesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'packages.pickup_images'.tr(),
          style: context.textTheme.titleMedium!.copyWith(
            color: context.colorScheme.onPrimary,
          ),
        ),
        8.h.boxH,
        SizedBox(
          height: 64.h,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: 2,
            itemBuilder:
                (context, index) => Padding(
                  padding: context.only(right: 8.w),
                  child: Container(
                    width: 64.w,
                    decoration: BoxDecoration(
                      color: AppColors.grey200,
                      shape: BoxShape.rectangle,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
          ),
        ),
      ],
    );
  }
}
