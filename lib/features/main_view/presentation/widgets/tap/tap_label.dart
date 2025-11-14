import 'package:flutter/material.dart';
import '../../../../../core/theming/app_text_styles.dart';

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
          style:
              isSelected
                  ? AppTextStyles.selectedNavBar
                  : AppTextStyles.nonSelectedNavBar,
        )
        : const SizedBox();
  }
}
