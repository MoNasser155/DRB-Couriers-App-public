import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:flutter/material.dart';

class SectionTitle extends StatelessWidget {
  final String title;
  final Color? color;
  final TextStyle? textStyle;

  const SectionTitle({
    super.key,
    required this.title,
    this.color,
    this.textStyle,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        title,
        style:
            textStyle ??
            context.textTheme.headlineMedium!.copyWith(
              color: color ?? context.colorScheme.secondary,
            ),
      ),
    );
  }
}
