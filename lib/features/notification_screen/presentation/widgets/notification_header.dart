import 'package:courier_app/core/extensions/custom_sizedbox.dart';
import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NotificationHeader extends StatelessWidget {
  const NotificationHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'notifications.title'.tr(),
              style: context.textTheme.bodyLarge,
            ),
            8.h.boxH,
            Text(
              'notifications.unread_count'.tr(),
              style: context.textTheme.labelMedium!.copyWith(
                color: context.colorScheme.secondaryFixed,
              ),
            ),
          ],
        ),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
          decoration: BoxDecoration(
            color: context.secondaryContainer,
            shape: BoxShape.rectangle,
            borderRadius: BorderRadius.circular(4.r),
          ),
          child: Center(
            child: Text(
              'notifications.new_count'.tr(),
              style: context.textTheme.labelSmall!.copyWith(
                color: context.colorScheme.secondary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
