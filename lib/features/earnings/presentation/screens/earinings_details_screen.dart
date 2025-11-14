import 'package:courier_app/features/earnings/presentation/widgets/custom_app_bar_with_divider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:courier_app/features/earnings/presentation/widgets/earnings_stat_card.dart';
import 'package:courier_app/features/earnings/presentation/widgets/earnings_line_chart.dart';

class EarningsDetailsScreen extends StatelessWidget {
  const EarningsDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAppBarWithDivider(title: 'Dec 14 - Dec 20'),

      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 40.h),

            Text(
              '\$750.45',
              style: TextStyle(fontSize: 48.sp, fontWeight: FontWeight.w800),
            ),

            SizedBox(height: 40.h),

            SizedBox(
              height: 220.h,
              child: Padding(
                padding: EdgeInsets.only(
                  left: 4.w,
                  right: 20.w,
                  top: 16.h,
                  bottom: 8.h,
                ),
                child: const EarningsLineChart(),
              ),
            ),

            SizedBox(height: 48.h),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Row(
                children: [
                  EarningsStatCard(
                    icon: Icons.access_time,
                    label: 'Time',
                    value: '42h 32m',
                  ),
                  SizedBox(width: 16.w),
                  EarningsStatCard(
                    icon: Icons.calendar_today,
                    label: 'Deliveries',
                    value: '38',
                  ),
                ],
              ),
            ),

            SizedBox(height: 40.h),
          ],
        ),
      ),
    );
  }
}
