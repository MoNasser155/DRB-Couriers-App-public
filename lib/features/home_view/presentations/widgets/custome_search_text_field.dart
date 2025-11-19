import 'package:courier_app/core/constants/app_assets.dart';
import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:courier_app/core/theming/app_colors.dart';
import 'package:courier_app/core/theming/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomeSearchTextField extends StatelessWidget {
  const CustomeSearchTextField({
    super.key,
    required this.hintText,
    this.controller,
    this.onSubmitted,
  });
  final String hintText;
  final TextEditingController? controller;
  final void Function(String)? onSubmitted;
  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onSubmitted: onSubmitted,
      keyboardType: TextInputType.text,
      decoration: InputDecoration(
        prefixIcon: SizedBox(
          width: 10.w,
          height: 10.h,
          child: Center(child: SvgPicture.asset(Assets.iconsEllipse)),
        ),

        hintText: hintText,
        hintStyle: AppTextStyles.avenir14Regular.copyWith(
          color: AppColors.grey400,
        ),

        filled: true,
        fillColor: context.secondaryContainer,
        border: noneBorder(),
        enabledBorder: noneBorder(),
        focusedBorder: buildBorder(),
      ),
    );
  }

  OutlineInputBorder buildBorder() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(4),
      borderSide: BorderSide(width: 1, color: Colors.white),
    );
  }

  OutlineInputBorder noneBorder() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(4),
      borderSide: BorderSide.none,
    );
  }
}
