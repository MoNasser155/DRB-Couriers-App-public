import 'package:flutter/material.dart';


class TabLabel extends StatelessWidget {
  const TabLabel({super.key, required this.label, required this.isSelected});

  final String label;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      overflow: TextOverflow.ellipsis,
      // need app text style
      // style:
      //     isSelected ? AppTextTheme.selectedTap : AppTextTheme.nonSelectedTap,
    );
  }
}
