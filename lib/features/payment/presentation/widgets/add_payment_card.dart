import 'package:flutter/material.dart';

import '../../../../core/theming/app_colors.dart';
import '../../../../core/theming/app_text_styles.dart';
import '../../../../core/widgets/custom_list_tile.dart';

class AddPaymentCard extends StatelessWidget {
  final VoidCallback? onTap;
  final String title;

  const AddPaymentCard({
    super.key,
    this.onTap,
    this.title = 'Add a payment method',
  });

  @override
  Widget build(BuildContext context) {
    return CustomListTile(
      icon: Icons.add,
      title: title,
      onTap: onTap,
      backgroundColor: AppColors.darkSurface,
      showBorder: true,
      borderColor: AppColors.grey800.withAlpha(60),
      iconBackgroundColor: AppColors.primaryColor.withAlpha(31),
      titleStyle: AppTextStyles.avenir16Regular.copyWith(
        color: AppColors.primaryColor,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}
