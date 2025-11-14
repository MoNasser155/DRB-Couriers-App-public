import 'package:courier_app/core/theming/app_colors.dart';
import 'package:flutter/material.dart';

class Devider extends StatelessWidget {
  const Devider({super.key, this.color});
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Divider(
      thickness: 0.5,
      endIndent: 14,
      indent: 13,
      color: color ?? AppColors.primaryColor,
    );
  }
}
