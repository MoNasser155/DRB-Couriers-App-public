import 'package:courier_app/core/helpers/base_extensions/context/padding.dart';
import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../../../core/constants/app_assets.dart';
import '../../../../../../core/routing/routes.dart';
import '../../../../../../core/widgets/custom_list_tile.dart';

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
    return CustomListTile(
      onTap: () {
        Navigator.pushNamed(
          context,
          Routes.editDocumentScreen,
          arguments: title,
        );
      },
      leading: SvgPicture.asset(icon, width: 32.w, height: 32.h),
      title: title,
      backgroundColor: context.secondaryContainer,
      padding: context.all(16),

      titleStyle: context.textTheme.titleMedium!.copyWith(
        color: context.colorScheme.onPrimary,
      ),
      trailing: SvgPicture.asset(
        isVerified ? Assets.iconsVerified : Assets.iconsWarning,
        width: 24.w,
        height: 24.h,
      ),
    );
  }
}
