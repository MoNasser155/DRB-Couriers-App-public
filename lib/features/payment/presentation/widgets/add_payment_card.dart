import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:flutter/material.dart';
import '../../../../core/theming/app_colors.dart';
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
      backgroundColor: context.secondaryContainer,
      showBorder: true,
      borderColor: AppColors.primaryColor,
      iconBackgroundColor: context.secondaryContainer,
      iconColor: context.colorScheme.secondary,
      showArrow: false,
      titleStyle: context.textTheme.titleMedium,
      subtitleStyle: context.textTheme.bodyMedium!.copyWith(
        color: context.colorScheme.secondaryFixed,
      ),
    );
  }
}
