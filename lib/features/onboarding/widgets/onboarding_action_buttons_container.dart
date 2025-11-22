import 'package:courier_app/core/constants/app_values.dart';
import 'package:courier_app/core/helpers/base_extensions/context/navigation.dart';
import 'package:courier_app/core/helpers/base_extensions/context/size_extension.dart';
import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:courier_app/core/routing/routes.dart';
import 'package:courier_app/core/theming/app_colors.dart';
import 'package:courier_app/core/widgets/app_text_button.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OnboardingActionButtonsContainer extends StatelessWidget {
  const OnboardingActionButtonsContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: context.onBoardingContainer,
      width: double.infinity,
      constraints: BoxConstraints(maxHeight: context.height * 0.26),
      padding: EdgeInsets.symmetric(
        horizontal: AppPadding.pf20,
        vertical: AppPadding.pf16,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'onboarding.welcome_title'.tr(),
            style: context.textTheme.displayLarge,
          ),
          const Spacer(),
          Row(
            spacing: 8.w,
            children: [
              Expanded(
                child: AppTextButton(
                  buttonText: 'onboarding.sign_in'.tr(),
                  onPressed: () {
                    context.pushReplacementNamed(Routes.loginScreen);
                  },
                ),
              ),
              Expanded(
                child: AppTextButton(
                  backgroundColor: AppColors.white,
                  buttonText: 'onboarding.register'.tr(),
                  textColor: AppColors.primaryColor,
                  onPressed: () {
                    Navigator.pushReplacementNamed(
                      context,
                      Routes.registerScreen,
                    );
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
