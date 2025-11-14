import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OutlinedDotsContainer extends StatelessWidget {
  const OutlinedDotsContainer({super.key, required this.color, this.width});
  final Color color;
  final double? width;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 16.w,
      height: 16.h,
      decoration: BoxDecoration(
        color: Colors.transparent,
        shape: BoxShape.circle,
        border: Border.all(color: color, width: width ?? 2),
      ),
    );
  }
}
