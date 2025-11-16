import 'package:courier_app/core/extensions/custom_sizedbox.dart';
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
            Text(
              'Welcome Back',
              style: AppTextStyles.ttNorms12Regular.copyWith(
                color: AppColors.white,
              ),
            ),
            Text(
              'John Doe',
              style: AppTextStyles.avenir16Regular.copyWith(
                color: AppColors.white,
              ),
            ),
          ],
        ),
        Spacer(),
        GestureDetector(
          onTap: () {
            Navigator.pushNamed(context, Routes.notificationsScreen);
          },
          child: Icon(Icons.notifications, size: 32, color: AppColors.white),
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
