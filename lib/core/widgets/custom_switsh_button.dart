import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:flutter/material.dart';

import '../theming/app_colors.dart';

class CustomSwitchButton extends StatelessWidget {
  const CustomSwitchButton({super.key, required this.value, this.onChanged});

  final bool value;
  final void Function(bool)? onChanged;

  @override
  Widget build(BuildContext context) {
    return Switch(
      value: value,
      onChanged: onChanged,
      activeThumbColor: AppColors.primaryColor,
      activeTrackColor: AppColors.primaryColor.withAlpha(60),
      inactiveThumbColor: context.colorScheme.secondaryFixed,
      inactiveTrackColor: context.colorScheme.secondaryFixed.withAlpha(60),
      trackOutlineColor: WidgetStateProperty.all<Color>(Colors.transparent),
    );
  }
}
