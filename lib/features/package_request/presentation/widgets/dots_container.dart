import 'package:courier_app/core/theming/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DotsContainer extends StatelessWidget {
  const DotsContainer({super.key, this.color});
  final Color? color;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 6.w,
      height: 6.h,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color ?? AppColors.primaryColor,
      ),
    );
  }
}
