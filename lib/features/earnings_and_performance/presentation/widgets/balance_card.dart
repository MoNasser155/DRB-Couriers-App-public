import 'package:courier_app/core/custom_container.dart';
import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BalanceCard extends StatelessWidget {
  final double balance;
  final String asAtDate;
  final String currency;

  const BalanceCard({
    super.key,
    required this.balance,
    required this.asAtDate,
    this.currency = 'USD',
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,

      padding: EdgeInsets.symmetric(vertical: 30.h, horizontal: 16.w),
      decoration: BoxDecoration(
        color: context.primaryContainer,
        borderRadius: BorderRadius.circular(5.r),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Current Balance ($currency)',
                style: context.textTheme.labelSmall!.copyWith(
                  color: context.colorScheme.secondaryFixed,
                ),
              ),
              SizedBox(height: 11.h),
              Text('As at $asAtDate', style: context.textTheme.labelMedium),
            ],
          ),

          Padding(
            padding: EdgeInsets.only(top: 5.h),
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: '\$ ',
                    style: context.textTheme.bodyMedium!.copyWith(
                      color: context.colorScheme.onPrimary,
                    ),
                  ),
                  TextSpan(
                    text: balance.toStringAsFixed(2),
                    style: context.textTheme.displayLarge!.copyWith(
                      fontSize: 32.sp,
                      color: context.colorScheme.onPrimary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
