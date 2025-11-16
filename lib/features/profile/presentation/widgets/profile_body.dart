import 'package:courier_app/core/extensions/custom_sizedbox.dart';
import 'package:courier_app/core/helpers/base_extensions/context/navigation.dart';
import 'package:courier_app/core/helpers/base_extensions/context/padding.dart';
import 'package:courier_app/core/routing/routes.dart';
import 'package:courier_app/core/theming/app_colors.dart';
import 'package:courier_app/core/theming/app_text_styles.dart';
import 'package:courier_app/core/widgets/app_text_button.dart';
import 'package:courier_app/features/profile/presentation/widgets/profile_avatar.dart';
import 'package:courier_app/features/profile/presentation/widgets/profile_menu_iteam.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_values.dart';

class ProfileBody extends StatelessWidget {
  const ProfileBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: context.symmetric(horizontal: 20.w, vertical: 35.h),
        child: Column(
          children: [
            ProfileAvatar(firstName: 'Nourhan', lastName: 'Ayman'),
            12.h.boxH,
            Text(
              'Nourhan Ayman',
              style: AppTextStyles.avenir24Bold.copyWith(
                color: AppColors.primaryColor,
              ),
            ),
            5.h.boxH,
            Text(
              'nour@gmail.com',
              style: AppTextStyles.avenir16Regular.copyWith(
                color: AppColors.darkOnPrimary,
              ),
            ),
            5.h.boxH,
            Divider(
              indent: 20.w,
              endIndent: 20.w,
              thickness: 1,
              color: AppColors.darkGray,
            ),
            ProfileMenuItem(
              titleKey: 'Edit Profile',
              icon: Icons.person_outline,
              onTap: () {
                context.pushNamed(Routes.editProfileScreen);
              },
            ),
            ProfileMenuItem(
              titleKey: 'Vehicle Info',
              icon: Icons.directions_car_outlined,
              onTap: () {
                context.pushNamed(Routes.vehicleInfoScreen);
              },
            ),
            ProfileMenuItem(
              icon: Icons.password_sharp,
              titleKey: 'change password',
              onTap: () {
                context.pushNamed(Routes.changePasswordScreen);
              },
            ),
            ProfileMenuItem(
              titleKey: 'Payments',
              icon: Icons.payment_outlined,
              onTap: () {
                context.pushNamed(Routes.paymentMethodsScreen);
              },
            ),
            ProfileMenuItem(
              titleKey: 'Documents',
              icon: Icons.description_outlined,
              onTap: () {
                context.pushNamed(Routes.documentsScreen);
              },
            ),
            ProfileMenuItem(
              titleKey: 'Settings',
              icon: Icons.settings_outlined,
              onTap: () {
                context.pushNamed(Routes.settingsScreen);
              },
            ),
            ProfileMenuItem(
              titleKey: 'Support/FAQ',
              icon: Icons.help_outline,
              onTap: () {
                context.pushNamed(Routes.supportScreen);
              },
            ),

            ProfileMenuItem(
              titleKey: 'Terms & Conditions',
              icon: Icons.document_scanner_outlined,
              onTap: () {
                context.pushNamed(Routes.termsAndConditionsScreen);
              },
            ),
            10.h.boxH,
            AppTextButton(
              buttonText: 'logo out',
              onPressed: () {},
              buttonHeight: 56.h,
              borderRadius: AppRadius.kRadius12,
              backgroundColor: Colors.transparent,
              borderColor: AppColors.primaryColor,
              textColor: AppColors.primaryColor,
            ),
          ],
        ),
      ),
    );
  }
}
