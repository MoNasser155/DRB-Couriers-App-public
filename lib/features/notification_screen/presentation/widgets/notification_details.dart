import 'package:courier_app/core/extensions/custom_sizedbox.dart';
import 'package:courier_app/core/helpers/base_extensions/context/padding.dart';
import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:courier_app/core/theming/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class NotificationDetails extends StatelessWidget {
  const NotificationDetails({
    super.key,
    this.icon,
    required this.title,
    required this.subtitle,
    required this.isRead,
    this.iconContainerColor,
    required this.time,
  });
  final Widget? icon;
  final String title;
  final String subtitle;
  final bool isRead;
  final Color? iconContainerColor;
  final String time;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: context.symmetric(horizontal: 12, vertical: 12),
      width: double.infinity.w,
      // height: 110.h,
      decoration: BoxDecoration(
        color: context.notificationCard,
        shape: BoxShape.rectangle,
        border: Border.all(color: AppColors.primaryColor, width: 1.w),
        borderRadius: BorderRadius.circular(4.r),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 30.w,

            decoration: BoxDecoration(
              color: iconContainerColor ?? Color(0xff07443c),
              shape: BoxShape.rectangle,
              borderRadius: BorderRadius.circular(4.r),
            ),
            child: Padding(
              padding: context.only(bottom: 40.h, top: 10.h),
              child: icon,
            ),
          ),
          8.w.boxW,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      title,
                      style: context.textTheme.titleMedium!.copyWith(
                        color: context.colorScheme.onPrimary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    isRead
                        ? Container(
                          width: 8.w,
                          height: 8.h,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.primaryColor,
                          ),
                        )
                        : Container(),
                  ],
                ),
                8.h.boxH,
                Text(
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  subtitle,
                  style: context.textTheme.titleSmall!.copyWith(
                    fontWeight: FontWeight.w500,
                    fontSize: 13.sp,
                  ),
                ),
                8.h.boxH,
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Icon(
                      FontAwesomeIcons.clock,
                      size: 10.sp,
                      color: context.colorScheme.secondaryFixed,
                    ),
                    4.w.boxW,
                    Text(
                      time,
                      style: context.textTheme.titleSmall!.copyWith(
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
