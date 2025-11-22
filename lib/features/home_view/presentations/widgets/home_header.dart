import 'package:courier_app/core/di/services_locator.dart';
import 'package:courier_app/core/extensions/custom_sizedbox.dart';
import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:courier_app/core/routing/routes.dart';
import 'package:courier_app/core/theming/app_colors.dart';
import 'package:courier_app/core/theming/app_text_styles.dart';
import 'package:courier_app/features/auth/data/repos/auth_repo.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final authRepo = sl<AuthRepo>();
    final user = authRepo.getCurrentUser();
    final username = user?.username ?? "";
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('home.welcome_back'.tr(), style: context.textTheme.bodySmall),
            Text(
              username,
              style: context.textTheme.headlineSmall!.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        Spacer(),
        GestureDetector(
          onTap: () {
            Navigator.pushNamed(context, Routes.notificationsScreen);
          },
          child: Icon(
            Icons.notifications,
            size: 32,
            color: context.colorScheme.onPrimary,
          ),
        ),
        16.w.boxW,
        CircleAvatar(
          radius: 16.r,
          backgroundColor: AppColors.lightCyan,
          child: Text(
            _initials(username),
            style: AppTextStyles.avenir16Regular,
          ),
        ),
      ],
    );
  }

  String _initials(String name) {
    final parts = name.split(" ");
    if (parts.length < 2) return parts.first.substring(0, 1).toUpperCase();
    return (parts[0][0] + parts[1][0]).toUpperCase();
  }
}
