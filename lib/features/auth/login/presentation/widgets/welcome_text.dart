import 'package:courier_app/core/helpers/helper_methods/spacing.dart';
import 'package:courier_app/core/theming/app_colors.dart';
import 'package:courier_app/core/theming/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class WelcomeText extends StatelessWidget {
  const WelcomeText({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Welcome Back',
          style: AppTextStyles.avenir30Black.copyWith(
            fontSize: 25.sp,
            color: AppColors.white,
          ),
        ),
        verticalSpace(7),
        Text(
          'Please input your information',
          style: AppTextStyles.googleSans13Regular.copyWith(
            color: AppColors.subtitleGray,
          ),
        ),
      ],
    );
  }
}
