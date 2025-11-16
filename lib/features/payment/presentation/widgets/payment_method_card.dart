import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theming/app_colors.dart';
import '../../../../core/theming/app_text_styles.dart';
import '../../../../core/widgets/custom_list_tile.dart';

class PaymentMethodCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;
  final bool selected;

  const PaymentMethodCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.onTap,
    this.selected = false,
  });

  @override
  Widget build(BuildContext context) {
    return CustomListTile(
      icon: icon,
      title: title,
      subtitle: subtitle,
      onTap: onTap,
      backgroundColor: AppColors.darkSurface,
      showBorder: true,
      borderColor: AppColors.grey800.withAlpha(60),
      iconBackgroundColor: AppColors.primaryColor.withAlpha(31),
      showArrow: false,
      titleStyle: AppTextStyles.avenir16Regular.copyWith(
        color: AppColors.white,
        fontWeight: FontWeight.w600,
      ),
      subtitleStyle: AppTextStyles.avenir14Regular.copyWith(
        color: AppColors.grey400,
        fontSize: 12.sp,
      ),
      trailing:
          selected
              ? Icon(
                Icons.check_circle,
                color: AppColors.primaryColor,
                size: 20.sp,
              )
              : null,
    );
  }
}
