import 'package:courier_app/core/helpers/base_extensions/context/padding.dart';
import 'package:courier_app/core/theming/app_colors.dart';
import 'package:courier_app/core/theming/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/routing/routes.dart';

class DocumentItem extends StatelessWidget {
  final String icon;
  final String title;
  final bool isVerified;

  const DocumentItem({
    super.key,
    required this.icon,
    required this.title,

    required this.isVerified,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      tileColor: AppColors.grey300,
      onTap: () {
        Navigator.pushNamed(
          context,
          Routes.editDocumentScreen,
          arguments: title,
        );
      },
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
      contentPadding: context.symmetric(horizontal: 16.w, vertical: 8.h),
      leading: SvgPicture.asset(icon, width: 32.w, height: 32.h),
      title: Text(
        title,
        style: AppTextStyles.avenir16Regular.copyWith(color: AppColors.grey700),
      ),
      trailing: SvgPicture.asset(
        isVerified ? Assets.iconsVerified : Assets.iconsWarning,
        width: 24.w,
        height: 24.h,
      ),
    );
  }
}
