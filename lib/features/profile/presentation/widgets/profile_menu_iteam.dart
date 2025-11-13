import 'package:courier_app/core/helpers/base_extensions/context/padding.dart';
import 'package:courier_app/core/theming/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theming/app_colors.dart';

class ProfileMenuItem extends StatelessWidget {
  final IconData icon;
  final String titleKey;
  final VoidCallback? onTap;
  final bool? enabled;

  const ProfileMenuItem({
    super.key,
    required this.icon,
    required this.titleKey,
    required this.onTap,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          onTap: onTap,
          enabled: enabled ?? true,
          hoverColor: AppColors.primaryColor.withValues(alpha: 0.1),
          splashColor: AppColors.primaryColor.withValues(alpha: 0.2),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.r),
          ),
          contentPadding: context.symmetric(horizontal: 10.w, vertical: 3.h),
          leading: Icon(icon, color: AppColors.icons, size: 24.sp),
          title: Text(
            titleKey,
            style: AppTextStyles.avenir16Regular.copyWith(
              color: AppColors.icons,
            ),
          ),
        ),
      ],
    );
  }
}
