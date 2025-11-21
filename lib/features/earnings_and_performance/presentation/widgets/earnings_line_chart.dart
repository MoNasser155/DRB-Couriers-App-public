import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fl_chart/fl_chart.dart';

import '../../../../core/theming/app_colors.dart';

class EarningsLineChart extends StatelessWidget {
  final List<DailyChartData> dailyData;

  const EarningsLineChart({super.key, required this.dailyData});

  int get _highlightedDayIndex {
    if (dailyData.isEmpty) return 0;
    var maxIndex = 0;
    var maxAmount = dailyData[0].amount;
    for (var i = 1; i < dailyData.length; i++) {
      if (dailyData[i].amount > maxAmount) {
        maxAmount = dailyData[i].amount;
        maxIndex = i;
      }
    }
    return maxIndex;
  }

  List<FlSpot> get _chartSpots {
    if (dailyData.isEmpty) return [];

    final maxAmount = dailyData
        .map((e) => e.amount)
        .reduce((a, b) => a > b ? a : b);
    final minAmount = dailyData
        .map((e) => e.amount)
        .reduce((a, b) => a < b ? a : b);
    final range = maxAmount - minAmount;

    return dailyData.asMap().entries.map((entry) {
      final index = entry.key;
      final data = entry.value;

      final normalized =
          range > 0 ? 2.0 + ((data.amount - minAmount) / range) * 4.0 : 4.0;
      return FlSpot(index.toDouble(), normalized);
    }).toList();
  }

  double get _maxY {
    if (_chartSpots.isEmpty) return 8;
    final maxSpot = _chartSpots.map((s) => s.y).reduce((a, b) => a > b ? a : b);
    return (maxSpot + 2).ceilToDouble();
  }

  @override
  Widget build(BuildContext context) {
    if (dailyData.isEmpty) {
      return Center(
        child: Text(
          'No data available',
          style: context.textTheme.displaySmall!.copyWith(
            color: context.colorScheme.secondaryFixed,
          ),
        ),
      );
    }

    return LineChart(
      LineChartData(
        gridData: _buildGridData(context),

        titlesData: _buildTitlesData(context),

        borderData: FlBorderData(show: false),

        minX: 0,
        maxX: (dailyData.length - 1).toDouble(),
        minY: 0,
        maxY: _maxY,

        lineBarsData: [_buildLineChartBarData(context)],

        lineTouchData: _buildLineTouchData(context),
      ),
    );
  }

  FlGridData _buildGridData(BuildContext context) {
    return FlGridData(
      show: true,
      drawVerticalLine: false,
      horizontalInterval: 1.9,
      getDrawingHorizontalLine: (value) {
        return FlLine(
          color: context.colorScheme.secondaryFixed,
          strokeWidth: 1,
        );
      },
    );
  }

  FlTitlesData _buildTitlesData(BuildContext context) {
    return FlTitlesData(
      show: true,
      rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
      topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
      leftTitles: AxisTitles(
        sideTitles: SideTitles(
          showTitles: true,

          reservedSize: 32.w,
          interval: 2,
          getTitlesWidget: _buildLeftTitle,
        ),
      ),
      bottomTitles: AxisTitles(
        sideTitles: SideTitles(
          showTitles: true,
          reservedSize: 34.h,
          interval: 1,
          getTitlesWidget: _buildBottomTitle,
        ),
      ),
    );
  }

  Widget _buildLeftTitle(double value, TitleMeta meta) {
    return Padding(
      padding: EdgeInsets.only(right: 4.w),
      child: Text(
        '${value.toInt()}k',
        style: TextStyle(
          color: AppColors.grey400,
          fontSize: 10.sp,
          fontWeight: FontWeight.w400,
        ),
        textAlign: TextAlign.right,
      ),
    );
  }

  Widget _buildBottomTitle(double value, TitleMeta meta) {
    final index = value.toInt();

    if (index < 0 || index >= dailyData.length) {
      return const SizedBox.shrink();
    }

    final data = dailyData[index];

    return Padding(
      padding: EdgeInsets.only(top: 6.h),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            data.date,
            style: TextStyle(
              color: AppColors.grey400,
              fontSize: 10.sp,
              fontWeight: FontWeight.w500,
              height: 1.2,
            ),
          ),
          SizedBox(height: 1.h),
          Text(
            data.dayName,
            style: TextStyle(
              color: AppColors.grey400,
              fontSize: 9.sp,
              fontWeight: FontWeight.w400,
              height: 1.2,
            ),
          ),
        ],
      ),
    );
  }

  LineChartBarData _buildLineChartBarData(BuildContext context) {
    return LineChartBarData(
      spots: _chartSpots,
      isCurved: true,
      curveSmoothness: 0.35,
      color: context.colorScheme.secondaryFixed,
      barWidth: 2.5,
      isStrokeCapRound: true,
      dotData: FlDotData(show: true, getDotPainter: _buildDotPainter),
      belowBarData: BarAreaData(show: false),
    );
  }

  FlDotPainter _buildDotPainter(
    FlSpot spot,
    double percent,
    LineChartBarData barData,
    int index,
  ) {
    final isHighlighted = index == _highlightedDayIndex;

    return FlDotCirclePainter(
      radius: isHighlighted ? 5.5 : 3.5,
      color: isHighlighted ? Colors.white : AppColors.primaryColor,
      strokeWidth: isHighlighted ? 8 : 3,
      strokeColor: isHighlighted ? AppColors.primaryColor : Colors.white,
    );
  }

  LineTouchData _buildLineTouchData(BuildContext context) {
    return LineTouchData(
      enabled: true,
      touchTooltipData: LineTouchTooltipData(
        getTooltipColor: (touchedSpot) => Colors.grey.withValues(alpha: 0.8),
        tooltipRoundedRadius: 8.r,
        tooltipPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
        tooltipBorder: BorderSide(
          color: Colors.white.withValues(alpha: 0.2),
          width: 1,
        ),
        fitInsideHorizontally: true,
        fitInsideVertically: true,
        getTooltipItems: (touchedSpots) {
          return touchedSpots.map((LineBarSpot touchedSpot) {
            final dayIndex = touchedSpot.x.toInt();
            if (dayIndex < 0 || dayIndex >= dailyData.length) {
              return null;
            }

            final data = dailyData[dayIndex];

            return LineTooltipItem(
              'USD${data.amount.toStringAsFixed(2)}\n',
              TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
                fontSize: 13.sp,
              ),
              children: [
                TextSpan(
                  text: '${data.monthName} ${data.date}',
                  style: TextStyle(
                    color: const Color(0xFFE2E8F0),
                    fontSize: 10.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            );
          }).toList();
        },
      ),
      handleBuiltInTouches: true,
      getTouchedSpotIndicator: (barData, spotIndexes) {
        return spotIndexes.map((index) {
          return TouchedSpotIndicatorData(
            FlLine(
              color: AppColors.primaryColor.withValues(alpha: 0.3),
              strokeWidth: 2,
              dashArray: [5, 5],
            ),
            FlDotData(
              show: true,
              getDotPainter: (spot, percent, bar, index) {
                return FlDotCirclePainter(
                  radius: 6,
                  color: AppColors.primaryColor,
                  strokeWidth: 3,
                  strokeColor: Colors.white,
                );
              },
            ),
          );
        }).toList();
      },
    );
  }
}

class DailyChartData {
  final String date;
  final String dayName;
  final String monthName;
  final double amount;
  final int deliveries;

  const DailyChartData({
    required this.date,
    required this.dayName,
    required this.monthName,
    required this.amount,
    required this.deliveries,
  });
}
