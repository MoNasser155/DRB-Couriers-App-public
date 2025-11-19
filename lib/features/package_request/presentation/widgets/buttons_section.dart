import 'package:courier_app/core/theming/app_colors.dart';
import 'package:courier_app/features/home_view/presentations/widgets/custome_button.dart';
import 'package:courier_app/features/packages_screen/data/entities/package_entity.dart';
import 'package:flutter/material.dart';

import '../../../../core/routing/routes.dart';

class ButtonsSection extends StatelessWidget {
  const ButtonsSection({super.key, required this.packageEntity});
  final PackageEntity packageEntity;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CustomeButton(
          onPressed: () {
            Navigator.pushReplacementNamed(context, Routes.homeScreen);
          },
          text: 'Reject',
          backgroundColor: AppColors.darkGray,
          textColor: AppColors.primaryColor,
        ),
        CustomeButton(
          onPressed: () {
            Navigator.pushNamed(
              context,
              Routes.packageDetailsScreen,
              arguments: packageEntity, // Pass the selected package
            );
          },
          text: 'Accept',
          backgroundColor: AppColors.primaryColor,
          textColor: AppColors.white,
        ),
      ],
    );
  }
}
