import 'package:courier_app/core/theming/app_text_styles.dart';
import 'package:flutter/material.dart';

import '../../../../../../core/theming/app_colors.dart';
import '../../../../../../core/widgets/custom_list_tile.dart';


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
    return CustomListTile(
      icon: icon,
      title: titleKey,
      onTap: enabled == true ? onTap : null,
      titleStyle: AppTextStyles.avenir16Regular.copyWith(
        color: AppColors.icons,
      ),
      dense: true,
    );
  }
}
