import 'package:courier_app/core/routing/routes.dart';
import 'package:courier_app/core/theming/app_colors.dart';
import 'package:courier_app/core/theming/app_text_styles.dart';
import 'package:flutter/material.dart';

class RequestHeader extends StatelessWidget {
  const RequestHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Available requests',
          style: AppTextStyles.avenir14Bold.copyWith(color: AppColors.white),
        ),
        GestureDetector(
          onTap: () {
            Navigator.pushNamed(context, Routes.packageScreen);
          },
          child: Text(
            "View all",
            style: AppTextStyles.avenir12Medium.copyWith(
              color: AppColors.primaryColor,
            ),
          ),
        ),
      ],
    );
  }
}
