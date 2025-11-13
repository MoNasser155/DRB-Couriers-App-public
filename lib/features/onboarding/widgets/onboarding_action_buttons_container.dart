import 'package:courier_app/core/helpers/base_extensions/context/navigation.dart';
import 'package:courier_app/core/helpers/base_extensions/context/padding.dart';
import 'package:courier_app/core/routing/routes.dart';
import 'package:courier_app/core/theming/app_colors.dart';
import 'package:courier_app/core/theming/app_text_styles.dart';
import 'package:courier_app/core/widgets/app_text_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/routing/routes.dart';

class OnboardingActionButtonsContainer extends StatelessWidget {
  const OnboardingActionButtonsContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        color: AppColors.white,
        width: double.infinity,
        padding: context.symmetric(horizontal: 25.w, vertical: 34.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Welcome to DRB Couriers App',
              style: AppTextStyles.avenir30Black.copyWith(
                color: AppColors.black,
              ),
            ),
            const Spacer(),

            Row(
              spacing: 8.w,
              children: [
                Expanded(
                  child: AppTextButton(
                    buttonText: 'Sign In',
                    onPressed: () {
                      context.pushReplacementNamed(Routes.loginScreen);
                    },
                  ),
                ),
                Expanded(
                  child: AppTextButton(
                    backgroundColor: AppColors.white,
                    buttonText: 'Register',
                    textColor: AppColors.primaryColor,
                    onPressed: () {
                      Navigator.pushNamed(context, Routes.registerScreen);
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
