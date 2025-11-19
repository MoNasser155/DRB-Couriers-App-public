import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:courier_app/core/theming/app_colors.dart';
import 'package:courier_app/core/widgets/app_text_button.dart';
import 'package:courier_app/features/packages_screen/data/entities/package_entity.dart';
import 'package:flutter/material.dart';
import '../../../../core/constants/app_values.dart';
import '../../../../core/routing/routes.dart';

class ButtonsSection extends StatelessWidget {
  const ButtonsSection({super.key, required this.packageEntity});
  final PackageEntity packageEntity;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: AppSpacing.h16,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: AppTextButton(
            buttonText: 'Reject',
            onPressed: () {
              Navigator.pushReplacementNamed(context, Routes.homeScreen);
            },
            textColor: AppColors.primaryColor,
            backgroundColor: context.secondaryContainer,
            borderColor: Colors.transparent,
          ),
        ),
        Expanded(
          child: AppTextButton(
            buttonText: 'Accept',
            onPressed: () {
              Navigator.pushNamed(
                context,
                Routes.packageDetailsScreen,
                arguments: packageEntity, // Pass the selected package
              );
            },
          ),
        ),
      ],
    );
  }
}
