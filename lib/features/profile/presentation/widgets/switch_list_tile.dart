import 'package:courier_app/core/theming/app_colors.dart';
import 'package:courier_app/core/theming/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileMenuSwitchItem extends StatelessWidget {
  const ProfileMenuSwitchItem({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
    required this.onChanged,
  });

  final IconData icon;
  final String title;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      decoration: BoxDecoration(
        color: AppColors.grey300.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: AppColors.grey400.withValues(alpha: 0.2),
          width: 1,
        ),
      ),
      child: SwitchListTile(
        secondary: Icon(
          icon,
          color: value ? AppColors.primaryColor : AppColors.grey600,
          size: 28.sp,
        ),
        title: Text(
          title,
          style: AppTextStyles.avenir16Regular.copyWith(
            color: AppColors.grey400,
            fontWeight: FontWeight.w500,
          ),
        ),
        value: value,
        onChanged: onChanged,
        activeThumbColor: AppColors.primaryColor,
        activeTrackColor: AppColors.primaryColor.withValues(alpha: 0.5),
        inactiveThumbColor: AppColors.grey500,
        inactiveTrackColor: AppColors.grey400.withValues(alpha: 0.3),
        contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
      ),
    );
  }
}
