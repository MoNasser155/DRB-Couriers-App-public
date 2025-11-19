import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:flutter/material.dart';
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
      titleStyle: context.textTheme.titleMedium!.copyWith(
        color: context.colorScheme.onPrimary,
      ),
      dense: true,
    );
  }
}
