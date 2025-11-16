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
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        Row(
          children: [
            Text(
              value,
              style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w400),
              textAlign: TextAlign.center,
            ),
            if (showStar) ...[
              SizedBox(width: 4.w),
              Icon(Icons.star, size: 24.sp, color: const Color(0xFFFFC107)),
            ],
          ],
        ),
      ],
    );
  }
}
