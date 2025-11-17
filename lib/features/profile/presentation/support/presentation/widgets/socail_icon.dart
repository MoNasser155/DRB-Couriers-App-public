import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../core/theming/app_colors.dart';

class SocialIcon extends StatelessWidget {
  const SocialIcon({super.key, required this.icon, this.onTap});
  final IconData icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12.r),
      child: Container(
        padding: EdgeInsets.all(12.r),
        decoration: BoxDecoration(
          color: AppColors.darkSurface,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: AppColors.grey800.withAlpha(76), width: 1),
        ),
        child: Icon(icon, color: AppColors.primaryColor, size: 24.sp),
      ),
    );
  }
}
