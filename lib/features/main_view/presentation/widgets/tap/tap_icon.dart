import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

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
                ? context.colorScheme.onPrimaryFixed
                : context.colorScheme.secondaryFixed, // need to be refactored
            BlendMode.srcIn,
          ),
        ),
      ),
    );
  }
}
