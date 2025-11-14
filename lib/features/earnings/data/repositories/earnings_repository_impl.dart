import 'dart:async';
import 'dart:math';

import 'package:courier_app/features/earnings/data/models/earnings_summary_model.dart';

class EarningsRepositoryImpl {
  EarningsRepositoryImpl();

  Future<EarningsSummaryModel> fetchEarningsSummary(
    DateTime startDate,
    DateTime endDate,
  ) async {
    // simulate network delay
    await Future.delayed(const Duration(milliseconds: 300));

    final weekIndex = _weekIndex(startDate);
    final rnd = Random(weekIndex);

    final balance = 200 + rnd.nextDouble() * 1200 + (weekIndex % 5) * 10;
    final deliveries = 10 + rnd.nextInt(50) + (weekIndex % 7);
    final totalMinutes = 30 * 60 + rnd.nextInt(5) * 60 + (weekIndex % 60);

    final nextPayout = DateTime(endDate.year, endDate.month, endDate.day + 3);

    // Generate daily earnings data
    final dailyEarnings = _generateDailyEarnings(startDate, endDate, rnd);

    return EarningsSummaryModel(
      currentBalance: double.parse(balance.toStringAsFixed(2)),
      currency: 'USD',
      asAtDate: _formatAsAtDate(endDate),
      startDate: startDate,
      endDate: endDate,
      nextPayoutDate: nextPayout,
      totalMinutes: totalMinutes,
      deliveries: deliveries,
      dailyEarnings: dailyEarnings,
    );
  }

  int _weekIndex(DateTime date) {
    final epoch = DateTime(1970);
    final days = date.difference(epoch).inDays;
    return (days / 7).floor();
  }

  List<DailyEarnings> _generateDailyEarnings(
    DateTime startDate,
    DateTime endDate,
    Random rnd,
  ) {
    final dailyList = <DailyEarnings>[];
    var currentDate = startDate;

    while (currentDate.isBefore(endDate) ||
        currentDate.isAtSameMomentAs(endDate)) {
      // Generate varying amounts for each day
      final dayOfWeek = currentDate.weekday;
      final baseAmount = 50.0 + rnd.nextDouble() * 150;

      // Friday and Saturday typically have higher earnings
      final multiplier = (dayOfWeek == 5 || dayOfWeek == 6) ? 1.5 : 1.0;
      final amount = baseAmount * multiplier;

      final dayDeliveries = 3 + rnd.nextInt(8);

      dailyList.add(
        DailyEarnings(
          date: currentDate,
          amount: double.parse(amount.toStringAsFixed(2)),
          deliveries: dayDeliveries,
        ),
      );

      currentDate = currentDate.add(const Duration(days: 1));
    }

    return dailyList;
  }

  String _formatAsAtDate(DateTime date) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return '${months[date.month - 1]} ${date.day}';
  }
}
