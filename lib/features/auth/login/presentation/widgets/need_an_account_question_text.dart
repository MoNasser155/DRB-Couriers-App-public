import 'package:courier_app/core/helpers/base_extensions/context/navigation.dart';
import 'package:courier_app/core/routing/routes.dart';
import 'package:courier_app/core/theming/app_colors.dart';
import 'package:courier_app/core/theming/app_text_styles.dart';
import 'package:flutter/material.dart';

import '../../../../../core/helpers/base_extensions/context/navigation.dart';
import '../../../../../core/routing/routes.dart';

class NeedAnAccountQuestionText extends StatelessWidget {
  const NeedAnAccountQuestionText({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'Need an account? ',
          style: AppTextStyles.avenir14Regular.copyWith(
            color: const Color(0xFFF2F2F7),
            fontWeight: FontWeight.w400,
          ),
        ),
        TextButton(
          onPressed: () {
            context.pushNamed(Routes.registerScreen);
          },
          style: TextButton.styleFrom(
            padding: EdgeInsets.zero,
            minimumSize: Size.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          child: Text(
            'Sign up',
            style: AppTextStyles.avenir14ExtraBold.copyWith(
              color: AppColors.primaryColor,
            ),
          ),
        ),
      ],
    );
  }
}
