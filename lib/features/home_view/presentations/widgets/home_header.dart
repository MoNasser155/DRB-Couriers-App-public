import 'package:courier_app/core/extensions/custom_sizedbox.dart';
import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:courier_app/core/routing/routes.dart';
import 'package:courier_app/core/theming/app_colors.dart';
import 'package:courier_app/core/theming/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Text('Welcome Back', style: context.textTheme.bodySmall),
            Text(
              'John Doe',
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
          child: Text('JD', style: AppTextStyles.avenir16Regular),
        ),

        // Container(
        //   height: 32.h,
        //   width: 32.w,
        //   decoration: BoxDecoration(
        //     shape: BoxShape.circle,
        //     color: AppColors.lightCyan,
        //   ),
        //   child: Center(
        //     child: Text('JD', style: AppTextStyles.avenir16Regular),
        //   ),
        // ),
      ],
    );
  }
}
