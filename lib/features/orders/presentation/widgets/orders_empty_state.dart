import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OrdersEmptyState extends StatelessWidget {
  const OrdersEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.inbox_outlined,
            size: 80.sp,
            color: context.colorScheme.onPrimary,
          ),
          SizedBox(height: 16.h),
          Text(
            'orders.no_active_orders'.tr(),
            style: context.textTheme.displaySmall!.copyWith(
              color: context.colorScheme.onPrimary,
            ),
          ),
          SizedBox(height: 16.h),
          Text(
            'orders.accepted_orders_appear'.tr(),
            style: TextStyle(
              fontSize: 14.sp,
              color: context.colorScheme.secondaryFixed,
            ),
          ),
        ],
      ),
    );
  }
}
