import 'package:courier_app/core/theming/app_colors.dart';
import 'package:courier_app/core/theming/app_styles.dart';
import 'package:flutter/material.dart';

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
      elevation: 0,
      leading:
          showBackButton
              ? IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: const Icon(
                  Icons.arrow_back_ios,
                  color: AppColors.grey300,
                ),
              )
              : SizedBox(),
      title:
          title.isNotEmpty
              ? Text(
                title,
                style: Styles.boldTextStyle14.copyWith(
                  color: AppColors.grey300,
                ),
              )
              : null,
      actions: actions,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(56);
}
