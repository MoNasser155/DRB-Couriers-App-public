import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';

class OrdersLoadingShimmer extends StatelessWidget {
  const OrdersLoadingShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: true,
      child: ListView.builder(
        padding: EdgeInsets.symmetric(vertical: 16.h),
        itemCount: 6,
        itemBuilder: (context, index) {
          return Container(
            margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
            decoration: BoxDecoration(
              color: context.secondaryContainer,
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(
                color: context.colorScheme.secondaryFixed,
                width: 1,
              ),
            ),
            child: Padding(
              padding: EdgeInsets.all(16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 150.w,
                            height: 18.h,
                            decoration: BoxDecoration(
                              color: context.colorScheme.secondaryFixed
                                  .withValues(alpha: 0.3),
                              borderRadius: BorderRadius.circular(4.r),
                            ),
                          ),
                          SizedBox(height: 6.h),
                          Container(
                            width: 100.w,
                            height: 14.h,
                            decoration: BoxDecoration(
                              color: context.colorScheme.secondaryFixed
                                  .withValues(alpha: 0.3),
                              borderRadius: BorderRadius.circular(4.r),
                            ),
                          ),
                        ],
                      ),
                      Container(
                        width: 80.w,
                        height: 28.h,
                        decoration: BoxDecoration(
                          color: context.colorScheme.secondaryFixed.withValues(
                            alpha: 0.3,
                          ),
                          borderRadius: BorderRadius.circular(6.r),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 16.h),
                  Row(
                    children: [
                      Container(
                        width: 18.w,
                        height: 18.h,
                        decoration: BoxDecoration(
                          color: context.colorScheme.secondaryFixed.withValues(
                            alpha: 0.3,
                          ),
                          shape: BoxShape.circle,
                        ),
                      ),
                      SizedBox(width: 8.w),
                      Container(
                        width: 120.w,
                        height: 14.h,
                        decoration: BoxDecoration(
                          color: context.colorScheme.secondaryFixed.withValues(
                            alpha: 0.3,
                          ),
                          borderRadius: BorderRadius.circular(4.r),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 12.h),
                  Row(
                    children: [
                      Container(
                        width: 18.w,
                        height: 18.h,
                        decoration: BoxDecoration(
                          color: context.colorScheme.secondaryFixed.withValues(
                            alpha: 0.3,
                          ),
                          shape: BoxShape.circle,
                        ),
                      ),
                      SizedBox(width: 8.w),
                      Expanded(
                        child: Column(
                          children: [
                            Container(
                              width: double.infinity,
                              height: 13.h,
                              decoration: BoxDecoration(
                                color: context.colorScheme.secondaryFixed
                                    .withValues(alpha: 0.3),
                                borderRadius: BorderRadius.circular(4.r),
                              ),
                            ),
                            SizedBox(height: 4.h),
                            Container(
                              width: double.infinity,
                              height: 13.h,
                              decoration: BoxDecoration(
                                color: context.colorScheme.secondaryFixed
                                    .withValues(alpha: 0.3),
                                borderRadius: BorderRadius.circular(4.r),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 16.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        width: 90.w,
                        height: 36.h,
                        decoration: BoxDecoration(
                          color: context.colorScheme.secondaryFixed.withValues(
                            alpha: 0.3,
                          ),
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                      ),
                      Container(
                        width: 120.w,
                        height: 40.h,
                        decoration: BoxDecoration(
                          color: context.colorScheme.secondaryFixed.withValues(
                            alpha: 0.3,
                          ),
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
