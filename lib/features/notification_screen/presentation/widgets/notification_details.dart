import 'package:courier_app/core/extensions/custom_sizedbox.dart';
import 'package:courier_app/core/helpers/base_extensions/context/padding.dart';
import 'package:courier_app/core/theming/app_colors.dart';
import 'package:courier_app/core/theming/app_text_styles.dart';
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
      padding: context.symmetric(horizontal: 12, vertical: 20),
      width: double.infinity.w,
      height: 110.h,
      decoration: BoxDecoration(
        color: Color(0xFF0f2e31),
        shape: BoxShape.rectangle,
        border: Border(
          top: BorderSide(color: Color(0xff00c896), width: 1.w),
          bottom: BorderSide(color: Color(0xff00c896), width: 1.w),
          left: BorderSide(color: Color(0xff00c896), width: 1.w),
          right: BorderSide(color: Color(0xff00c896), width: 1.w),
        ),
        borderRadius: BorderRadius.circular(4.r),
      ),
      child: Row(
        children: [
          Container(
            width: 30.w,
            height: 110.h,
            decoration: BoxDecoration(
              color: iconContainerColor ?? Color(0xff07443c),
              shape: BoxShape.rectangle,
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Padding(padding: context.only(bottom: 40.h), child: icon),
          ),
          8.w.boxW,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(title, style: AppTextStyles.avenir15Bold),
                    isRead
                        ? Container(
                          width: 8.w,
                          height: 8.h,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Color(0xff00c896),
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
                  style: AppTextStyles.avenir13Regular.copyWith(
                    color: AppColors.grey400,
                  ),
                ),
                8.h.boxH,
                Row(
                  children: [
                    Icon(
                      FontAwesomeIcons.clock,
                      size: 10.sp,
                      color: AppColors.grey400,
                    ),
                    8.w.boxW,
                    Text(
                      time,
                      style: AppTextStyles.avenir13Regular.copyWith(
                        color: AppColors.grey400,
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
