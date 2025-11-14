import 'package:courier_app/core/theming/app_colors.dart';
import 'package:courier_app/core/theming/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool showBackButton;
  final List<Widget>? actions;

  const CustomAppBar({
    super.key,
    required this.title,
    this.showBackButton = false,
    this.actions,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.darkScaffoldBackgroundColor,
      surfaceTintColor: Colors.transparent,
      leading:
          showBackButton
              ? IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: const Icon(
                  Icons.arrow_back_ios,
                  color: AppColors.grey400,
                ),
              )
              : SizedBox(),
      title:
          title.isNotEmpty
              ? Text(
                title,
                style: AppTextStyles.avenir24Bold.copyWith(
                  color: AppColors.grey400,
                  fontSize: 18.sp,
                ),
              )
              : SizedBox(),
      actions: actions,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(56);
}
