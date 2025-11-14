import 'package:courier_app/core/theming/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppTextStyles {
  static String? fontFamily = 'Avenir';
  // ========== Avenir Font ==========
  static TextStyle avenir30Black = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w900,
    fontSize: 30.sp,
    height: 1.0,
  );

  static TextStyle buttonTextStyle = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w800,
    fontSize: 14.sp,
    height: 1.0,
    color: AppColors.white,
  );
  static TextStyle appBarTextStyle = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w800,
    fontSize: 16.sp,
    height: 1.0,
    color: AppColors.white,
  );

  static TextStyle selectedNavBar = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w900,
    fontSize: 10.sp,
    height: 1.0,
    color: AppColors.primaryColor,
  );
  static TextStyle nonSelectedNavBar = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w500,
    fontSize: 10.sp,
    height: 1.0,
  );

  static TextStyle avenir25Heavy = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w800,
    fontSize: 25.sp,
    color: AppColors.white,
    height: 1.0,
  );
  static TextStyle avenir25Black = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w900,
    fontSize: 25.sp,
    color: AppColors.white,
    height: 1.0,
  );

  static TextStyle avenir24Bold = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w800,
    fontSize: 24.sp,
    height: 1.0,
  );

  static TextStyle avenir20Medium = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w500,
    fontSize: 20.sp,
    height: 1.0,
  );

  static TextStyle avenir20Bold = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w800,
    fontSize: 20.sp,
    height: 1.0,
  );

  static TextStyle avenir18Medium = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w500,
    fontSize: 18.sp,
    height: 1.25,
  );
  static TextStyle avenir18Black = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w900,
    fontSize: 18.sp,
    height: 1.25,
  );

  static TextStyle avenir16Regular = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w400,
    fontSize: 16.sp,
    height: 1.5,
  );

  static TextStyle avenir16Medium = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w500,
    fontSize: 16.sp,
    height: 1.0,
  );

  static TextStyle avenir15Medium = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w500,
    fontSize: 15.sp,
    height: 1.0,
  );

  static TextStyle avenir15Bold = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w800,
    fontSize: 15.sp,
    height: 1.0,
  );

  static TextStyle avenir14Bold = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w800,
    fontSize: 14.sp,
    height: 1.43,
  );
  static TextStyle avenir14Regular = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w500,
    fontSize: 14.sp,
    height: 1.0,
  );

  static TextStyle avenir14Medium = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w500,
    fontSize: 14.sp,
    height: 1.14,
  );

  static TextStyle avenir14ExtraBold = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w800,
    fontSize: 14.sp,
  );

  static TextStyle avenir13Regular = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w500,
    fontSize: 13.sp,
    height: 1.0,
  );

  static TextStyle avenir12Medium = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w500,
    fontSize: 12.sp,
    height: 1.0,
  );

  static TextStyle avenir12Regular = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w500,
    fontSize: 12.sp,
    height: 1.0,
  );

  static TextStyle avenir10Regular = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w400,
    fontSize: 10.sp,
    height: 1.0,
  );

  static TextStyle avenir10Light = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w300,
    fontSize: 10.sp,
    height: 1.0,
  );

  static TextStyle avenir9Regular = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w400,
    fontSize: 9.sp,
    height: 1.0,
  );

  static TextStyle avenir8Bold = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w800,
    fontSize: 8.sp,
    height: 1.2,
    letterSpacing: 0.16,
  );

  static TextStyle avenir8Light = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w300,
    fontSize: 8.sp,
    height: 1.2,
    letterSpacing: 0.16,
  );

  // ========== Baloo Font ==========
  static TextStyle baloo30Regular = TextStyle(
    fontFamily: 'Baloo2',
    fontWeight: FontWeight.w400,
    fontSize: 30.sp,
    height: 34 / 30, // leading-[34px] from Figma
  );

  static TextStyle baloo25Regular = TextStyle(
    fontFamily: 'Baloo2',
    fontWeight: FontWeight.w400,
    fontSize: 25.sp,
    height: 1.0,
  );

  // ========== Google Sans ==========
  static TextStyle googleSans20Medium = TextStyle(
    fontFamily: 'Google Sans',
    fontWeight: FontWeight.w500,
    fontSize: 20.sp,
    height: 1.0,
  );

  static TextStyle googleSans14Regular = TextStyle(
    fontFamily: 'Google Sans',
    fontWeight: FontWeight.w400,
    fontSize: 14.sp,
    height: 1.0,
  );

  static TextStyle googleSans13Regular = TextStyle(
    fontFamily: 'Google Sans',
    fontWeight: FontWeight.w400,
    fontSize: 13.sp,
    height: 1.0,
  );

  // ========== TT Norms Pro ==========
  static TextStyle ttNorms12Regular = TextStyle(
    fontFamily: 'TT Norms Pro',
    fontWeight: FontWeight.w400,
    fontSize: 12.sp,
    height: 20 / 12,
  );
}
