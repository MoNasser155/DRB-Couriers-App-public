import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fl_chart/fl_chart.dart';

/// A line chart widget that displays earnings data over a week period.
/// Shows daily earnings with interactive touch functionality and tooltips.
class EarningsLineChart extends StatelessWidget {
  // Chart configuration constants
  static const _chartColor = Color(0xFF006970);
  static const _gridColor = Color(0xFFE5E5E5);
  static const _highlightedDayIndex = 4; // Friday

  // Chart data - represents earnings for each day
  static const _chartSpots = [
    FlSpot(0, 2.0), // Monday
    FlSpot(1, 5.5), // Tuesday
    FlSpot(2, 3.5), // Wednesday
    FlSpot(3, 4.2), // Thursday
    FlSpot(4, 6.0), // Friday (highlighted)
    FlSpot(5, 4.0), // Saturday
    FlSpot(6, 2.5), // Sunday
  ];

  static const _days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
  static const _dates = ['14', '15', '16', '17', '18', '19', '20'];

  const EarningsLineChart({super.key});

  @override
  Widget build(BuildContext context) {
    return LineChart(
      LineChartData(
        // Grid configuration
        gridData: _buildGridData(),

        // Axis titles configuration
        titlesData: _buildTitlesData(),

        // Border configuration
        borderData: FlBorderData(show: false),

        // Chart bounds
        minX: 0,
        maxX: 6,
        minY: 0,
        maxY: 8,

        // Line data
        lineBarsData: [_buildLineChartBarData()],

        // Touch interaction
        lineTouchData: _buildLineTouchData(),
      ),
    );
  }

  /// Builds grid configuration for the chart
  FlGridData _buildGridData() {
    return FlGridData(
      show: true,
      drawVerticalLine: false,
      horizontalInterval: 1.9,
      getDrawingHorizontalLine: (value) {
        return FlLine(color: _gridColor, strokeWidth: 1);
      },
    );
  }

  /// Builds all axis titles configuration
  FlTitlesData _buildTitlesData() {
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

  /// Builds left axis title widget (Y-axis)
  Widget _buildLeftTitle(double value, TitleMeta meta) {
    return Padding(
      padding: EdgeInsets.only(right: 4.w),
      child: Text(
        '${value.toInt()}k',
        style: TextStyle(
          color: const Color(0xFFB0B0B0),
          fontSize: 10.sp,
          fontWeight: FontWeight.w400,
        ),
        textAlign: TextAlign.right,
      ),
    );
  }

  /// Builds bottom axis title widget (X-axis)
  Widget _buildBottomTitle(double value, TitleMeta meta) {
    final index = value.toInt();

    if (index < 0 || index >= _days.length) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: EdgeInsets.only(top: 6.h),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            _dates[index],
            style: TextStyle(
              color: const Color(0xFF848484),
              fontSize: 10.sp,
              fontWeight: FontWeight.w500,
              height: 1.2,
            ),
          ),
          SizedBox(height: 1.h),
          Text(
            _days[index],
            style: TextStyle(
              color: const Color(0xFF848484),
              fontSize: 9.sp,
              fontWeight: FontWeight.w400,
              height: 1.2,
            ),
          ),
        ],
      ),
    );
  }

  /// Builds the main line chart data
  LineChartBarData _buildLineChartBarData() {
    return LineChartBarData(
      spots: _chartSpots,
      isCurved: true,
      curveSmoothness: 0.35,
      color: Colors.black,
      barWidth: 2.5,
      isStrokeCapRound: true,
      dotData: FlDotData(show: true, getDotPainter: _buildDotPainter),
      belowBarData: BarAreaData(show: false),
    );
  }

  /// Builds dot painter for chart points
  FlDotPainter _buildDotPainter(
    FlSpot spot,
    double percent,
    LineChartBarData barData,
    int index,
  ) {
    final isHighlighted = index == _highlightedDayIndex;

    return FlDotCirclePainter(
      radius: isHighlighted ? 5.5 : 3.5,
      color: isHighlighted ? Colors.white : Colors.white,
      strokeWidth: isHighlighted ? 8 : 3,
      strokeColor: isHighlighted ? _chartColor : Colors.black,
    );
  }

  /// Builds touch interaction configuration
  LineTouchData _buildLineTouchData() {
    return LineTouchData(
      enabled: true,
      touchTooltipData: LineTouchTooltipData(
        getTooltipColor: (touchedSpot) => Colors.white.withOpacity(0.9),
        tooltipRoundedRadius: 8.r,
        tooltipPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
        tooltipBorder: const BorderSide(color: Color(0xFFE0E0E0), width: 1),
        fitInsideHorizontally: true,
        fitInsideVertically: true,
        getTooltipItems: (touchedSpots) {
          return touchedSpots.map((LineBarSpot touchedSpot) {
            final dayIndex = touchedSpot.x.toInt();
            final amount = (touchedSpot.y * 2650).toInt();

            return LineTooltipItem(
              '₦$amount\n',
              TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w700,
                fontSize: 13.sp,
              ),
              children: [
                TextSpan(
                  text: 'Dec ${_dates[dayIndex]}',
                  style: TextStyle(
                    color: const Color(0xFF757575),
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
              color: _chartColor.withOpacity(0.3),
              strokeWidth: 2,
              dashArray: [5, 5],
            ),
            FlDotData(
              show: true,
              getDotPainter: (spot, percent, bar, index) {
                return FlDotCirclePainter(
                  radius: 6,
                  color: _chartColor,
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
