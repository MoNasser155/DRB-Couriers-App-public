import 'package:courier_app/core/custom_container.dart';
import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theming/app_colors.dart';

class ReviewItem extends StatelessWidget {
  final String name;
  final double rating;
  final String comment;
  final String time;
  final bool showDivider;

  const ReviewItem({
    super.key,
    required this.name,
    required this.rating,
    required this.comment,
    required this.time,
    this.showDivider = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 46.w,
              height: 46.w,
              decoration: const BoxDecoration(
                color: AppColors.primaryColor,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(name[0], style: context.textTheme.headlineMedium),
              ),
            ),

            SizedBox(width: 12.w),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        name,
                        style: context.textTheme.titleMedium!.copyWith(
                          color: context.colorScheme.onPrimary,
                        ),
                      ),
                      Container(
                        height: 26.h,
                        width: 60.w,
                        decoration: BoxDecoration(
                          color: context.secondaryContainer,
                          border: Border.all(
                            color: const Color(0xFF18D387),
                            width: 1,
                          ),
                          borderRadius: BorderRadius.circular(13.r),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.star,
                              size: 12.sp,
                              color: const Color(0xFFFFC107),
                            ),
                            SizedBox(width: 4.w),
                            Text(
                              rating.toStringAsFixed(1),
                              style: context.textTheme.bodySmall!.copyWith(
                                color: context.colorScheme.secondaryFixed,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 10.h),

                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      comment,
                      style: context.textTheme.bodySmall!.copyWith(
                        color: context.colorScheme.secondaryFixed,
                      ),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),

                  SizedBox(height: 10.h),

                  Text(
                    time,
                    style: context.textTheme.labelSmall!.copyWith(
                      color: context.colorScheme.secondaryFixed,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),

        if (showDivider) ...[
          SizedBox(height: 16.h),
          Divider(
            color: context.colorScheme.onSecondaryFixed,
            thickness: 1.2,
            height: 10.h,
            indent: 20.w,
            endIndent: 20.w,
          ),
          SizedBox(height: 16.h),
        ],
      ],
    );
  }
}
