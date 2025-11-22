import 'package:courier_app/core/constants/app_assets.dart';
import 'package:courier_app/core/helpers/base_extensions/context/padding.dart';
import 'package:courier_app/core/helpers/helper_methods/spacing.dart';
import 'package:courier_app/features/notification_screen/presentation/widgets/notification_details.dart';
import 'package:courier_app/features/notification_screen/presentation/widgets/notification_header.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class NotificationScreenBody extends StatelessWidget {
  const NotificationScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: context.symmetric(horizontal: 12, vertical: 20),
        child: Column(
          children: [
            NotificationHeader(),
            verticalSpace(12),
            NotificationDetails(
              time: 'notifications.mins_ago'.tr(),
              title: 'notifications.package_delivered'.tr(),
              subtitle: 'notifications.package_delivered_message'.tr(),
              isRead: true,
              icon: Icon(Icons.check_circle_outline, color: Color(0xff00c896)),
            ),
            verticalSpace(12),
            NotificationDetails(
              time: 'notifications.min_ago'.tr(),
              title: 'notifications.package_picked_up'.tr(),
              subtitle: 'notifications.package_picked_up_message'.tr(),
              isRead: true,
              icon: Center(
                child: SvgPicture.asset(
                  Assets.iconsPackages,
                  width: 20.w,
                  colorFilter: const ColorFilter.mode(
                    Color(0xff00c896),
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ),
            verticalSpace(12),
            NotificationDetails(
              time: 'notifications.hour_ago'.tr(),
              title: 'notifications.payment_received'.tr(),
              subtitle: 'notifications.payment_received_message'.tr(),
              isRead: false,
              iconContainerColor: Color(0xff0c3730),
              icon: Center(
                child: SvgPicture.asset(
                  Assets.iconsDolarIcon,
                  width: 10.w,
                  colorFilter: const ColorFilter.mode(
                    Color(0xff02a045),
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ),
            verticalSpace(12),
            NotificationDetails(
              time: 'notifications.2_hours_ago'.tr(),
              title: 'notifications.out_for_delivery'.tr(),
              subtitle: 'notifications.out_for_delivery_message'.tr(),
              isRead: false,
              iconContainerColor: Color(0xff0f313d),
              icon: Icon(
                FontAwesomeIcons.truck,
                color: Color(0xff2268c8),
                size: 15.sp,
              ),
            ),
            verticalSpace(12),
            NotificationDetails(
              time: 'notifications.3_hours_ago'.tr(),
              title: 'notification.delivery_delayed'.tr(),
              subtitle: 'notifications.delivery_delayed_message'.tr(),
              isRead: false,
              iconContainerColor: Color(0xff574c1f),
              icon: Icon(
                FontAwesomeIcons.exclamation,
                color: Color(0xfff4a91f),
                size: 15.sp,
              ),
            ),
            verticalSpace(12),
            NotificationDetails(
              time: 'notifications.5_hours_ago'.tr(),
              title: 'notifications.package_delivered'.tr(),
              subtitle: 'notifications.package_delivered_message'.tr(),
              isRead: false,
              icon: Icon(Icons.check_circle_outline, color: Color(0xff00c896)),
            ),
          ],
        ),
      ),
    );
  }
}
