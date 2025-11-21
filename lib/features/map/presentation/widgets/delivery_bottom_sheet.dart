import 'package:courier_app/core/di/services_locator.dart';
import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:courier_app/features/auth/data/repos/auth_repo.dart';
import 'package:courier_app/features/packages_screen/data/entities/package_entity.dart';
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
  final PackageEntity packageEntity;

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
    required this.packageEntity,
  });

  @override
  Widget build(BuildContext context) {
    final authRepo = sl<AuthRepo>();
    final user = authRepo.getCurrentUser();
    final username = user?.username ?? "";
    final rating = user?.rating ?? 0.0;
    final fullStars = rating.floor();
    final hasHalfStar = (rating - fullStars) >= 0.5;

    return Container(
      height: 200.h,
      margin: EdgeInsets.symmetric(horizontal: 20.w),
      decoration: BoxDecoration(
        color: context.colorScheme.secondary,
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
                      _initials(username),
                      style: TextStyle(
                        fontSize: 24.sp,
                        fontWeight: FontWeight.w500,
                        color: context.colorScheme.onTertiary,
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
                        username,
                        style: TextStyle(
                          fontSize: 16.sp,

                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        user!.totalDeliveries.toString(),
                        style: TextStyle(
                          fontSize: 12.sp,

                          fontWeight: FontWeight.w500,
                          color: const Color(0xFFE2E8F0),
                        ),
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
                            user.rating!.toStringAsFixed(1),
                            style: TextStyle(
                              fontSize: 12.sp,

                              fontWeight: FontWeight.w500,
                              color: const Color(0xFFE2E8F0),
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
                packageEntity.packageContent,
                style: TextStyle(
                  fontSize: 15.sp,

                  fontWeight: FontWeight.w400,
                  color: const Color(0xFFE2E8F0),
                ),
              ),
            ),
            SizedBox(height: 5.h),

            Align(
              alignment: Alignment.centerLeft,
              child: RichText(
                text: TextSpan(
                  style: TextStyle(
                    fontSize: 10.sp,

                    fontWeight: FontWeight.w400,
                  ),
                  children: [
                    const TextSpan(
                      text: 'Receipient: ',
                      style: TextStyle(color: Color(0xFFE2E8F0)),
                    ),
                    TextSpan(
                      text: packageEntity.recipientInfo.name,
                      style: const TextStyle(color: Color(0xFFE2E8F0)),
                    ),
                    TextSpan(
                      text: packageEntity.recipientInfo.phone,
                      style: const TextStyle(color: Color(0xFF18D387)),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 10.h),

            ElevatedButton(
              onPressed: onStartDelivery,
              style: ElevatedButton.styleFrom(
                backgroundColor: context.colorScheme.primary,
                minimumSize: Size(double.infinity, 42.h),
                padding: EdgeInsets.symmetric(vertical: 6.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(2.816.r),
                ),
                elevation: 0,
              ),
              child: Text(
                'Start Delivery',
                style: TextStyle(
                  fontSize: 14.sp,

                  fontWeight: FontWeight.w900,
                  color: context.colorScheme.onPrimary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _initials(String name) {
    final parts = name.split(" ");
    if (parts.length < 2) return parts.first.substring(0, 1).toUpperCase();
    return (parts[0][0] + parts[1][0]).toUpperCase();
  }
}
