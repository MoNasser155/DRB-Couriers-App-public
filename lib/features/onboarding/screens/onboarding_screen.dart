import 'package:courier_app/core/constants/app_assets.dart';
import 'package:courier_app/core/helpers/base_extensions/context/padding.dart';
import 'package:courier_app/features/onboarding/widgets/onboarding_action_buttons_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Spacer(),
            // Onboarding Logo
            Padding(
              padding: context.only(left: 34.w),
              child: SvgPicture.asset(Assets.imagesOnboardingLogo),
            ),
            Spacer(),
            // Onboarding Image
            Center(child: Image.asset(Assets.imagesOnboarding, height: 330.h)),
            OnboardingActionButtonsContainer(),
          ],
        ),
      ),
    );
  }
}
