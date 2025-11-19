import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:courier_app/core/widgets/app_text_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DeliveryBottomSheet extends StatelessWidget {
  final String driverName;
  final String driverInitials;
  final int totalDeliveries;
  final double rating;
  final String packageType;
  final String recipientName;
  final String recipientPhone;
  final VoidCallback onStartDelivery;

  const DeliveryBottomSheet({
    super.key,
    required this.driverName,
    required this.driverInitials,
    required this.totalDeliveries,
    required this.rating,
    required this.packageType,
    required this.recipientName,
    required this.recipientPhone,
    required this.onStartDelivery,
  });

  @override
  Widget build(BuildContext context) {
    final fullStars = rating.floor();
    final hasHalfStar = (rating - fullStars) >= 0.5;

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20.w),
      decoration: BoxDecoration(
        color: context.colorScheme.surfaceContainer,
        borderRadius: BorderRadius.all(Radius.circular(15.r)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.45),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(14.w),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 56.w,
                  height: 56.w,
                  decoration: BoxDecoration(
                    color: context.colorScheme.tertiary,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      driverInitials,
                      style: context.textTheme.displayMedium?.copyWith(
                        color: context.colorScheme.primaryFixed,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 11.w),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        driverName,
                        style: context.textTheme.titleMedium?.copyWith(
                          color: context.colorScheme.onPrimary,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        '$totalDeliveries Deliveries',
                        style: context.textTheme.bodyMedium,
                      ),
                      SizedBox(height: 4.h),

                      Row(
                        children: [
                          ...List.generate(
                            fullStars,
                            (index) => Icon(
                              Icons.star,
                              size: 16.sp,
                              color: const Color(0xFFFFC107),
                            ),
                          ),
                          if (hasHalfStar)
                            Icon(
                              Icons.star_half,
                              size: 16.sp,
                              color: const Color(0xFFFFC107),
                            ),
                          ...List.generate(
                            5 - fullStars - (hasHalfStar ? 1 : 0),
                            (index) => Icon(
                              Icons.star_border,
                              size: 16.sp,
                              color: const Color(0xFFFFC107),
                            ),
                          ),
                          SizedBox(width: 6.w),
                          Text(
                            rating.toStringAsFixed(1),
                            style: context.textTheme.bodySmall!.copyWith(
                              color: const Color(0xFFFFC107),
                            ),
                          ),
                        ],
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
                packageType,
                style: context.textTheme.titleMedium?.copyWith(
                  color: context.colorScheme.onPrimary,
                ),
              ),
            ),
            SizedBox(height: 5.h),

            Align(
              alignment: Alignment.centerLeft,
              child: RichText(
                text: TextSpan(
                  style: context.textTheme.labelSmall!.copyWith(
                    color: context.colorScheme.secondaryFixed,
                  ),
                  children: [
                    TextSpan(
                      text: 'Receipient: ',
                      // style: context.textTheme.labelSmall!.copyWith(
                      //   color: context.colorScheme.secondaryFixed,
                      // ),
                    ),
                    TextSpan(
                      text: '$recipientName  ',
                      // style: const TextStyle(color: Color(0xFFE2E8F0)),
                    ),
                    TextSpan(
                      text: recipientPhone,
                      style: context.textTheme.labelSmall!.copyWith(
                        color: context.colorScheme.secondary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 10.h),

            AppTextButton(
              buttonText: 'Start Delivery',
              onPressed: () {},
              buttonHeight: 40.h,
            ),
          ],
        ),
      ),
    );
  }
}
