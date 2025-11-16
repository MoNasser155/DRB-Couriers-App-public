import 'package:courier_app/features/earnings_and_performance/presentation/widgets/balance_card.dart';
import 'package:courier_app/features/earnings_and_performance/presentation/widgets/date_range_selector.dart';
import 'package:courier_app/features/earnings_and_performance/presentation/widgets/info_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EarningsContent extends StatelessWidget {
  final DateTime startDate;
  final DateTime endDate;
  final double balance;
  final String asAtDate;
  final String? nextPayoutDate;
  final String timeValue;
  final String deliveriesValue;
  final VoidCallback? onPrevious;
  final VoidCallback? onNext;
  final VoidCallback? onSeeDetails;

  const EarningsContent({
    super.key,
    required this.startDate,
    required this.endDate,
    required this.balance,
    required this.asAtDate,
    this.nextPayoutDate,
    required this.timeValue,
    required this.deliveriesValue,
    this.onPrevious,
    this.onNext,
    this.onSeeDetails,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(height: 30.h),
        DateRangeSelector(
          startDate: startDate,
          endDate: endDate,
          onPrevious: onPrevious,
          onNext: onNext,
        ),

        const SizedBox(height: 35),

        Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: BalanceCard(balance: balance, asAtDate: asAtDate),
        ),

        SizedBox(height: 16.h),

        Text(
          'Next Payout due on ${nextPayoutDate ?? ''}',
          style: TextStyle(fontSize: 12.sp, color: const Color(0xFFE2E8F0)),
        ),

        SizedBox(height: 54.h),

        Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            children: [
              InfoRow(label: 'Time', value: timeValue),
              InfoRow(label: 'Deliveries', value: deliveriesValue),
            ],
          ),
        ),

        SizedBox(height: 24.h),

        Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: ElevatedButton(
            onPressed: onSeeDetails,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF18D387),
              minimumSize: Size(double.infinity, 42.h),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(2.r),
              ),
              elevation: 0,
            ),
            child: Text(
              'See Details',
              style: TextStyle(
                fontSize: 14.sp,
                fontFamily: 'Avenir',
                fontWeight: FontWeight.w900,
                color: Colors.white,
              ),
            ),
          ),
        ),

        const SizedBox(height: 100),
      ],
    );
  }
}
