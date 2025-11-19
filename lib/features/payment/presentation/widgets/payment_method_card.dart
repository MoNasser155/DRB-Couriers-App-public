import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/theming/app_colors.dart';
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
      backgroundColor: context.secondaryContainer,
      showBorder: selected ? true : false,
      borderColor: context.colorScheme.outline,
      iconBackgroundColor: context.secondaryContainer,
      iconColor: context.colorScheme.secondary,
      showArrow: false,
      titleStyle: context.textTheme.titleMedium,
      subtitleStyle: context.textTheme.bodyMedium!.copyWith(
        color: context.colorScheme.secondaryFixed,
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
