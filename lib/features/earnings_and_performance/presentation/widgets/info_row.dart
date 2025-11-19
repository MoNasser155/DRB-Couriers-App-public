import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class InfoRow extends StatelessWidget {
  final String label;
  final String value;
  final bool showDivider;

  const InfoRow({
    super.key,
    required this.label,
    required this.value,
    this.showDivider = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: context.textTheme.bodySmall!.copyWith(
                color: context.colorScheme.onPrimary,
              ),
            ),
            Text(
              value,
              style: context.textTheme.bodySmall!.copyWith(
                color: context.colorScheme.secondaryFixed,
              ),
            ),
          ],
        ),
        if (showDivider) ...[
          SizedBox(height: 12.h),
          const _DashedLine(),
          SizedBox(height: 22.h),
        ],
      ],
    );
  }
}

class _DashedLine extends StatelessWidget {
  const _DashedLine();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final dashWidth = 5.0.w;
        final dashSpace = 3.0.w;

        final height = 1.0.h;

        final boxWidth = constraints.constrainWidth();
        final dashCount = (boxWidth / (dashWidth + dashSpace)).floor();
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(dashCount, (_) {
            return Container(
              width: dashWidth,
              height: height,
              color: context.colorScheme.secondaryFixed,
            );
          }),
        );
      },
    );
  }
}
