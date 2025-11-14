import 'package:courier_app/core/theming/app_colors.dart';
import 'package:flutter/material.dart';

class PackagesDevider extends StatelessWidget {
  const PackagesDevider({super.key});

  @override
  Widget build(BuildContext context) {
    return const Divider(
      thickness: 1,
      endIndent: 14,
      indent: 13,
      color: AppColors.primaryColor,
    );
  }
}
