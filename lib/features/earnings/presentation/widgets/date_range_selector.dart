import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

class DateRangeSelector extends StatelessWidget {
  final DateTime startDate;
  final DateTime endDate;
  final VoidCallback? onPrevious;
  final VoidCallback? onNext;
  final String? dateFormat;
  final TextStyle? textStyle;
  final double? visualButtonSize;
  final EdgeInsets? touchPadding;
  final Duration step;

  final bool enabledPrevious;
  final bool enabledNext;

  const DateRangeSelector({
    super.key,
    required this.startDate,
    required this.endDate,
    this.onPrevious,
    this.onNext,
    this.dateFormat,
    this.textStyle,
    this.visualButtonSize,
    this.touchPadding,
    this.step = const Duration(days: 7),
    this.enabledPrevious = true,
    this.enabledNext = true,
  });

  String _formatDate(BuildContext context, DateTime date) {
    try {
      if (dateFormat != null && dateFormat!.isNotEmpty) {
        return DateFormat(dateFormat).format(date);
      } else {
        return DateFormat.MMMd(
          Localizations.localeOf(context).toString(),
        ).format(date);
      }
    } catch (e) {
      final months = [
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

  @override
  Widget build(BuildContext context) {
    final effectiveButtonSize = visualButtonSize ?? 35.w;
    final effectivePadding = touchPadding ?? EdgeInsets.all(4.w);

    final effectiveTextStyle =
        textStyle ??
        TextStyle(
          fontSize: 15.sp,
          fontWeight: FontWeight.w500,
          color: Colors.white,
          letterSpacing: 0.14,
        );

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _CircularArrowButton(
          icon: Icons.arrow_back_ios_new,
          onTap: enabledPrevious ? onPrevious : null,
          color: Colors.white.withValues(alpha: 0.10),
          iconColor: context.colorScheme.primary,
          visualSize: effectiveButtonSize,
          touchPadding: effectivePadding,
          semanticLabel: 'Previous range by ${step.inDays} days',
        ),
        SizedBox(width: 16.w),
        Semantics(
          label:
              'Date range: ${_formatDate(context, startDate)} to ${_formatDate(context, endDate)}',
          child: Text(
            '${_formatDate(context, startDate)} - ${_formatDate(context, endDate)}',
            style: effectiveTextStyle,
          ),
        ),
        SizedBox(width: 16.w),
        _CircularArrowButton(
          icon: Icons.arrow_forward_ios,
          onTap: enabledNext ? onNext : null,
          color: Colors.white.withValues(alpha: 0.10),
          iconColor: context.colorScheme.primary,
          visualSize: effectiveButtonSize,
          touchPadding: effectivePadding,
          semanticLabel: 'Next range by ${step.inDays} days',
        ),
      ],
    );
  }
}

class _CircularArrowButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onTap;
  final Color color;
  final Color iconColor;
  final double visualSize;
  final EdgeInsets touchPadding;
  final String? semanticLabel;

  const _CircularArrowButton({
    required this.icon,
    this.onTap,
    required this.color,
    required this.iconColor,
    required this.visualSize,
    required this.touchPadding,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: semanticLabel,
      button: true,
      enabled: onTap != null,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(visualSize / 2),
          child: Container(
            width: visualSize,
            height: visualSize,
            decoration: BoxDecoration(
              color: onTap == null ? color.withOpacity(0.5) : color,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Icon(
                icon,
                size: 14.sp,
                color: onTap == null ? iconColor.withOpacity(0.5) : iconColor,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
