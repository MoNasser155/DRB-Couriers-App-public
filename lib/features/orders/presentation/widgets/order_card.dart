import 'package:courier_app/core/enums/packages_status.dart';
import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:courier_app/core/routing/routes.dart';
import 'package:courier_app/features/packages_screen/data/entities/package_entity.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OrderCard extends StatelessWidget {
  final PackageEntity package;
  final VoidCallback onFinish;

  const OrderCard({super.key, required this.package, required this.onFinish});

  PackagesStatus _getPackageStatus() {
    switch (package.status.toLowerCase()) {
      case 'accepted':
      case 'in_progress':
      case 'inprogress':
        return PackagesStatus.inProgress;
      case 'delivered':
      case 'completed':
        return PackagesStatus.completed;
      case 'cancelled':
      case 'canceled':
        return PackagesStatus.canceled;
      default:
        return PackagesStatus.inProgress;
    }
  }

  @override
  Widget build(BuildContext context) {
    final status = _getPackageStatus();

    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,
          Routes.packageDetailsScreen,
          arguments: package,
        );
      },
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: context.secondaryContainer,
          borderRadius: BorderRadius.circular(6.r),
          border: Border.all(color: Colors.grey.shade200, width: 1),
        ),
        child: Padding(
          padding: EdgeInsets.all(16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header: Order ID and Status
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Order #${package.packageId.substring(package.packageId.length > 12 ? package.packageId.length - 12 : 0)}',
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w700,
                            color: context.colorScheme.onSecondaryContainer,
                            letterSpacing: -0.3,
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          package.deliveryType,
                          style: TextStyle(
                            fontSize: 13.sp,
                            color: context.colorScheme.onSecondaryContainer,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 12.w,
                      vertical: 6.h,
                    ),
                    decoration: BoxDecoration(
                      color: status.color.withValues(alpha:0.1),
                      borderRadius: BorderRadius.circular(6.r),
                    ),
                    child: Text(
                      package.status.toUpperCase(),
                      style: TextStyle(
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w700,
                        color: status.color,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 16.h),

              // Recipient Info
              Row(
                children: [
                  Icon(
                    Icons.person_outline,
                    size: 18.sp,
                    color: context.colorScheme.onSecondaryContainer,
                  ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Text(
                      package.recipientInfo.name,
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                        color: context.colorScheme.onSecondaryContainer,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),

              SizedBox(height: 10.h),

              // Address
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.location_on_outlined,
                    size: 18.sp,
                    color: context.colorScheme.onSecondaryContainer,
                  ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Text(
                      package.recipientInfo.address,
                      style: TextStyle(
                        fontSize: 13.sp,
                        color: context.colorScheme.onSecondaryContainer,
                        height: 1.4,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),

              SizedBox(height: 16.h),

              // Price and Action
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 12.w,
                      vertical: 8.h,
                    ),
                    decoration: BoxDecoration(
                      color: context.colorScheme.secondary.withValues(alpha:0.1),
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          package.price.toString(),
                          style: TextStyle(
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w700,
                            color: context.colorScheme.secondary,
                          ),
                        ),
                        SizedBox(width: 4.w),
                        Text(
                          'orders.egp'.tr(),
                          style: TextStyle(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w600,
                            color: context.colorScheme.secondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  ElevatedButton(
                    onPressed: onFinish,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: context.colorScheme.secondary,
                      foregroundColor: context.colorScheme.onSecondary,
                      padding: EdgeInsets.symmetric(
                        horizontal: 20.w,
                        vertical: 12.h,
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.check, size: 18.sp),
                        SizedBox(width: 6.w),
                        Text('orders.delivered_button'.tr()),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
