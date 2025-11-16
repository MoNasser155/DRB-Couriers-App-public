import 'package:courier_app/core/theming/app_colors.dart';
import 'package:courier_app/features/home_view/presentations/widgets/custome_button.dart';
import 'package:flutter/material.dart';

import '../../../../core/routing/routes.dart';

class ButtonsSection extends StatelessWidget {
  const ButtonsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CustomeButton(
          onPressed: () {},
          text: 'Reject',
          backgroundColor: AppColors.darkGray,
          textColor: AppColors.primaryColor,
        ),
        CustomeButton(
          onPressed: () {
            Navigator.pushNamed(context, Routes.mapRequestScreen);
          },
          text: 'Accept',
          backgroundColor: AppColors.primaryColor,
          textColor: AppColors.white,
        ),
      ],
    );
  }
}
