import 'package:courier_app/core/extensions/custom_sizedbox.dart';
import 'package:courier_app/core/theming/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ContentSection extends StatelessWidget {
  const ContentSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('What you are sending', style: AppTextStyles.avenir15Bold),
            8.h.boxH,
            Text('Electronics/Gadgets', style: AppTextStyles.avenir14Regular),
          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Receipient', style: AppTextStyles.avenir15Bold),
            8.h.boxH,
            Text('Donald Duck', style: AppTextStyles.avenir14Regular),
          ],
        ),
      ],
    );
  }
}
