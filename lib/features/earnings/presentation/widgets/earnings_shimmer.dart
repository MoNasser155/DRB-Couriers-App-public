import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:courier_app/features/earnings/presentation/widgets/balance_card.dart';
import 'package:courier_app/features/earnings/presentation/widgets/date_range_selector.dart';
import 'package:courier_app/features/earnings/presentation/widgets/info_row.dart';

class EarningsShimmer extends StatelessWidget {
  const EarningsShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    final mockStartDate = DateTime(2024, 11, 1);
    final mockEndDate = DateTime(2024, 11, 7);

    return Skeletonizer(
      enabled: true,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 30.h),

            DateRangeSelector(
              startDate: mockStartDate,
              endDate: mockEndDate,
              onPrevious: null,
              onNext: null,
            ),

            SizedBox(height: 35.h),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: BalanceCard(balance: 1234.56, asAtDate: 'Nov 14'),
            ),

            SizedBox(height: 16.h),

            Text(
              'Next Payout due on 2024-11-20',
              style: TextStyle(fontSize: 12.sp, color: Color(0xFF535353)),
            ),

            SizedBox(height: 54.h),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Column(
                children: [
                  InfoRow(label: 'Time', value: '8 Hours 30 Minutes'),
                  InfoRow(label: 'Deliveries', value: '42'),
                ],
              ),
            ),

            const SizedBox(height: 24),

            TextButton(
              onPressed: null,
              style: TextButton.styleFrom(
                padding: EdgeInsets.zero,
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: const Text(
                'See Details',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF091425),
                  decoration: TextDecoration.underline,
                  decorationColor: Color(0xFF091425),
                ),
              ),
            ),

            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }
}
