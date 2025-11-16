import 'package:courier_app/core/extensions/custom_sizedbox.dart';
import 'package:courier_app/core/theming/app_colors.dart';
import 'package:courier_app/core/theming/app_text_styles.dart';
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
            Text('Notification', style: AppTextStyles.avenir15Bold),
            8.h.boxH,
            Text(
              '2 unread notifications',
              style: AppTextStyles.avenir13Regular.copyWith(
                color: AppColors.grey400,
              ),
            ),
          ],
        ),
        Container(
          width: 50.w,
          height: 25.h,
          decoration: BoxDecoration(
            color: Color(0xff07443c),
            shape: BoxShape.rectangle,
            borderRadius: BorderRadius.circular(4.r),
          ),
          child: Center(
            child: Text(
              '2 New',
              style: AppTextStyles.avenir10Regular.copyWith(
                color: Color(0xff00c896),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
