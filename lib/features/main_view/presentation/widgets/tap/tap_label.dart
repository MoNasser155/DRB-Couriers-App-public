import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:flutter/material.dart';

class TabLabel extends StatelessWidget {
  const TabLabel({super.key, required this.label, required this.isSelected});

  final String label;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return isSelected
        ? Text(
          label,
          overflow: TextOverflow.ellipsis,
          style: context.textTheme.labelSmall,
        )
        : const SizedBox();
  }
}
