import 'package:courier_app/core/helpers/base_extensions/context/navigation.dart';
import 'package:flutter/material.dart';

import '../constants/app_values.dart';
import '../theming/app_colors.dart';
import '../theming/app_text_styles.dart';

class CustomAppbar extends StatelessWidget {
  const CustomAppbar({
    super.key,
    required this.title,
    this.suffix,
    this.applyPadding = false,
  });
  final String title;
  final Widget? suffix;
  final bool? applyPadding;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: AppPadding.pf16,
        horizontal: applyPadding == true ? AppPadding.pf20 : 0,
      ),
      child: Row(
        children: [
          InkWell(
            onTap: () {
              context.pop();
            },
            child: const Icon(
              Icons.arrow_back_ios_rounded,
              color: AppColors.primaryColor,
            ),
          ),
          Spacer(),
          Text(
            title,
            textAlign: TextAlign.center,
            style: AppTextStyles.appBarTextStyle,
          ),
          const Spacer(),
          suffix ?? const SizedBox(width: 24),
        ],
      ),
    );
  }
}
