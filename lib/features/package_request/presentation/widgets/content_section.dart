import 'package:courier_app/core/extensions/custom_sizedbox.dart';
import 'package:courier_app/core/theming/app_text_styles.dart';
import 'package:courier_app/features/packages_screen/data/entities/package_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ContentSection extends StatelessWidget {
  const ContentSection({super.key, required this.packageEntity});
  final PackageEntity packageEntity;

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
            Text(
              packageEntity.packageContent,
              style: AppTextStyles.avenir14Regular,
            ),
          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Receipient', style: AppTextStyles.avenir15Bold),
            8.h.boxH,
            Text(
              packageEntity.recipientInfo.name,
              style: AppTextStyles.avenir14Regular,
            ),
          ],
        ),
      ],
    );
  }
}
