import 'package:courier_app/core/extensions/custom_sizedbox.dart';
import 'package:courier_app/core/helpers/base_extensions/context/padding.dart';
import 'package:courier_app/core/theming/app_text_styles.dart';
import 'package:courier_app/features/profile/presentation/widgets/profile_avatar.dart';
import 'package:courier_app/features/profile/presentation/widgets/profile_menu_iteam.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileBody extends StatelessWidget {
  const ProfileBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: context.symmetric(horizontal: 20.w, vertical: 80.h),
        child: Column(
          children: [
            ProfileAvatar(firstName: 'Nourhan', lastName: 'Ayman'),
            12.h.boxH,
            Text('Nourhan Ayman', style: AppTextStyles.avenir24Bold),
            5.h.boxH,
            Text('nour@gmail.com', style: AppTextStyles.avenir16Regular),
            5.h.boxH,
            Divider(indent: 10.w, endIndent: 10.w, thickness: 1),

            ProfileMenuItem(
              titleKey: 'Edit Profile',
              icon: Icons.person_outline,
              onTap: () {},
            ),
            ProfileMenuItem(
              titleKey: 'Vehicle Info',
              icon: Icons.directions_car_outlined,
              onTap: () {},
            ),
            ProfileMenuItem(
              titleKey: 'Payments',
              icon: Icons.payment_outlined,
              onTap: () {},
            ),
            ProfileMenuItem(
              titleKey: 'Documents',
              icon: Icons.description_outlined,
              onTap: () {},
            ),
            ProfileMenuItem(
              titleKey: 'Settings',
              icon: Icons.settings_outlined,
              onTap: () {},
            ),
            ProfileMenuItem(
              titleKey: 'Support/FAQ',
              icon: Icons.help_outline,
              onTap: () {},
            ),
            ProfileMenuItem(
              titleKey: 'Invite Friends',
              icon: Icons.people_outline,
              onTap: () {},
            ),

            ProfileMenuItem(
              titleKey: 'Terms & Conditions',
              icon: Icons.article_outlined,
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }
}
