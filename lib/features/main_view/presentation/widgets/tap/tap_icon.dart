import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../core/theming/app_colors.dart';

class TabIcon extends StatelessWidget {
  const TabIcon({super.key, required this.icon, required this.isSelected});

  final String icon;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Transform.scale(
        scale: isSelected ? 1.2 : 0.9,
        child: SvgPicture.asset(
          icon,
          height: 24,
          width: 24,
          colorFilter: ColorFilter.mode(
            isSelected
                ? AppColors.primaryColor
                : AppColors.grey100, // need to be refactored
            BlendMode.srcIn,
          ),
        ),
      ),
    );
  }
}
