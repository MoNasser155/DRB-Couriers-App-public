import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class StatRow extends StatelessWidget {
  final String label;
  final String value;
  final bool showStar;

  const StatRow({
    super.key,
    required this.label,
    required this.value,
    this.showStar = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: context.textTheme.bodyMedium!.copyWith(
            color: context.colorScheme.onPrimary,
          ),
        ),
        Row(
          children: [
            Text(
              value,
              style: context.textTheme.titleMedium!.copyWith(
                color: context.colorScheme.secondary,
              ),
              textAlign: TextAlign.center,
            ),
            if (showStar) ...[
              SizedBox(width: 4.w),
              Icon(
                Icons.star_rounded,
                size: 24.sp,
                color: const Color(0xFFFFC107),
              ),
            ],
          ],
        ),
      ],
    );
  }
}
