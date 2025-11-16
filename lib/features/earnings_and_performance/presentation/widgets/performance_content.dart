import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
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
              StatRow(label: 'Total deliveries:', value: totalDeliveries),
              SizedBox(height: 8.h),
              StatRow(label: 'Total Earnings', value: totalEarnings),
              SizedBox(height: 8.h),
              StatRow(
                label: 'Total Rating:',
                value: totalRating,
                showStar: true,
              ),
            ],
          ),
        ),

        SizedBox(height: 32.h),

        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Recent reviews',
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w900,
                  color: Colors.white,
                ),
              ),
              GestureDetector(
                onTap: onViewAllReviews,
                child: Text(
                  'View All',
                  style: TextStyle(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w400,
                    color: const Color(0xFF18D387),
                    decoration: TextDecoration.underline,
                    decorationColor: const Color(0xFF18D387),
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
                        'No reviews yet',
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: Colors.white70,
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
