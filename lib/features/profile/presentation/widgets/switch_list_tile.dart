import 'package:courier_app/core/helpers/base_extensions/context/padding.dart';
import 'package:courier_app/core/theming/app_colors.dart';
import 'package:courier_app/core/theming/app_text_styles.dart';
import 'package:courier_app/core/widgets/custom_list_tile.dart';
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
    return Padding(
      padding: context.only(bottom: 12.h),
      child: CustomListTile(
        icon: icon,
        title: title,
        iconColor: value ? AppColors.primaryColor : AppColors.grey600,
        showArrow: false,
        showBorder: true,
        backgroundColor: AppColors.grey300.withValues(alpha: 0.2),
        titleStyle: AppTextStyles.avenir16Regular.copyWith(
          color: AppColors.grey400,
          fontWeight: FontWeight.w500,
        ),
        trailing: Switch(
          value: value,
          onChanged: onChanged,
          thumbColor: WidgetStateProperty.resolveWith<Color>((
            Set<WidgetState> states,
          ) {
            if (states.contains(WidgetState.selected)) {
              return AppColors.primaryColor;
            }
            return AppColors.grey500;
          }),
          trackColor: WidgetStateProperty.resolveWith<Color>((
            Set<WidgetState> states,
          ) {
            if (states.contains(WidgetState.selected)) {
              return AppColors.primaryColor.withValues(alpha: 0.5);
            }
            return AppColors.grey400.withValues(alpha: 0.3);
          }),
        ),
      ),
    );
  }
}
