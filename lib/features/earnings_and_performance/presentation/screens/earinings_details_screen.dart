import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:courier_app/features/earnings_and_performance/presentation/widgets/earnings_stat_card.dart';
import 'package:courier_app/features/earnings_and_performance/presentation/widgets/earnings_line_chart.dart';
import 'package:intl/intl.dart';
import '../../../../core/widgets/custom_appbar.dart';
import '../../data/models/earnings_summary_model.dart';

class EarningsDetailsScreen extends StatelessWidget {
  final DateTime startDate;
  final DateTime endDate;
  final double currentBalance;
  final int deliveries;
  final String readableTime;
  final List<DailyEarnings> dailyEarnings;

  const EarningsDetailsScreen({
    super.key,
    required this.startDate,
    required this.endDate,
    required this.currentBalance,
    required this.deliveries,
    required this.readableTime,
    required this.dailyEarnings,
  });

  String _formatDateRange() {
    final formatter = DateFormat('MMM d', 'en_US');
    return '${formatter.format(startDate)} - ${formatter.format(endDate)}';
  }

  List<DailyChartData> _convertToChartData() {
    return dailyEarnings.map((earning) {
      final date = earning.date;
      return DailyChartData(
        date: date.day.toString(),
        dayName: DateFormat('E', 'en_US').format(date), // Mon, Tue, etc.
        monthName: DateFormat('MMM', 'en_US').format(date), // Jan, Feb, etc.
        amount: earning.amount,
        deliveries: earning.deliveries,
      );
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: _formatDateRange(), showBackButton: true),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 40.h),

            Text(
              '\$${currentBalance.toStringAsFixed(2)}',
              style: context.textTheme.displayLarge!.copyWith(
                color: context.colorScheme.onPrimary,
                fontSize: 48.sp,
              ),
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
                child: EarningsLineChart(dailyData: _convertToChartData()),
              ),
            ),

            SizedBox(height: 48.h),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Row(
                children: [
                  EarningsStatCard(
                    icon: Icons.access_time,
                    label: 'earnings.time'.tr(),
                    value: readableTime,
                  ),
                  SizedBox(width: 16.w),
                  EarningsStatCard(
                    icon: Icons.calendar_today,
                    label: 'earnings.total_deliveries'.tr(),
                    value: '$deliveries',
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
