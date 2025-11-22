import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:easy_localization/easy_localization.dart';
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
      automaticallyImplyLeading: false,
      title: Row(
        children: [
          showBackButton
              ? InkWell(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Icon(
                  Icons.arrow_back_ios_rounded,
                  color: context.colorScheme.onPrimary,
                ),
              )
              : SizedBox(),
          Spacer(),
          title.isNotEmpty
              ? Text(title.tr(), style: context.textTheme.bodyLarge)
              : SizedBox(),
          Spacer(),
          actions != null ? Row(children: actions!) : const SizedBox(width: 24),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(56);
}
