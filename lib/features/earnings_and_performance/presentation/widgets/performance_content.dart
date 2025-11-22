import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/theming/app_colors.dart';
import 'stat_row.dart';
import 'review_item.dart';

class PerformanceContent extends StatelessWidget {
  final String totalDeliveries;
  final String totalEarnings;
  final String totalRating;
  final List<ReviewData> reviews;
  final VoidCallback? onViewAllReviews;

  const PerformanceContent({
    super.key,
    required this.totalDeliveries,
    required this.totalEarnings,
    required this.totalRating,
    required this.reviews,
    this.onViewAllReviews,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 30.h),

        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            children: [
              StatRow(
                label: 'earnings.total_deliveries'.tr(),
                value: totalDeliveries,
              ),
              SizedBox(height: 8.h),
              StatRow(
                label: 'earnings.total_earnings'.tr(),
                value: totalEarnings,
              ),
              SizedBox(height: 8.h),
              StatRow(
                label: 'earnings.total_rating'.tr(),
                value: totalRating,
                showStar: true,
              ),
            ],
          ),
        ),

        SizedBox(height: 20.h),

        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'earnings.recent_reviews'.tr(),
                style: context.textTheme.titleSmall!.copyWith(
                  color: context.colorScheme.onPrimary,
                ),
              ),
              GestureDetector(
                onTap: onViewAllReviews,
                child: Text(
                  'reviews.all_reviews'.tr(),
                  style: context.textTheme.bodySmall!.copyWith(
                    color: AppColors.primaryColor,
                  ),
                ),
              ),
            ],
          ),
        ),

        SizedBox(height: 8.h),

        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child:
              reviews.isEmpty
                  ? Padding(
                    padding: EdgeInsets.symmetric(vertical: 20.h),
                    child: Center(
                      child: Text(
                        'reviews.no_reviews'.tr(),
                        style: context.textTheme.titleLarge!.copyWith(
                          color: context.colorScheme.secondaryFixed,
                        ),
                      ),
                    ),
                  )
                  : Column(
                    children: [
                      for (int i = 0; i < reviews.length; i++) ...[
                        ReviewItem(
                          name: reviews[i].name,
                          rating: reviews[i].rating,
                          comment: reviews[i].comment,
                          time: reviews[i].time,
                          showDivider: i != reviews.length - 1,
                        ),
                        if (i != reviews.length - 1) SizedBox(height: 8.h),
                      ],
                    ],
                  ),
        ),

        SizedBox(height: 100.h),
      ],
    );
  }
}

class ReviewData {
  final String name;
  final double rating;
  final String comment;
  final String time;

  const ReviewData({
    required this.name,
    required this.rating,
    required this.comment,
    required this.time,
  });
}
