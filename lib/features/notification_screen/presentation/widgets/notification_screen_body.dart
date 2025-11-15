import 'package:courier_app/core/constants/app_assets.dart';
import 'package:courier_app/core/helpers/base_extensions/context/padding.dart';
import 'package:courier_app/core/helpers/helper_methods/spacing.dart';
import 'package:courier_app/features/notification_screen/presentation/widgets/notification_details.dart';
import 'package:courier_app/features/notification_screen/presentation/widgets/notification_header.dart';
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
              time: ' 2 mins ago',
              title: 'Package Delivered',
              subtitle:
                  'Your package PKG-2024-11-14-0847 has been successfully delivered to the recipient.',
              isRead: true,
              icon: Icon(Icons.check_circle_outline, color: Color(0xff00c896)),
            ),
            verticalSpace(12),
            NotificationDetails(
              time: '15 min ago',
              title: 'Package Picked Up',
              subtitle:
                  'Driver is on the way to pick up package PKG-2024-11-14-0921.',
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
              time: '1 hour ago',
              title: 'Payment Received',
              subtitle:
                  'Payment of \$24.99 has been successfully processed for package PKG-2024-11-14-0847.',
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
              time: '2 hours ago',
              title: 'Out for Delivery',
              subtitle:
                  'Package PKG-2024-11-14-0735 is out for delivery. Expected arrival: 2:30 PM.',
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
              time: '3 hours ago',
              title: 'Delivery Delayed',
              subtitle:
                  'Package PKG-2024-11-14-0623 delivery has been delayed due to traffic. New ETA: 5:00 PM.',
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
              time: '5 hours ago',
              title: 'Package Delivered',
              subtitle:
                  'Your package PKG-2024-11-14-0847 has been successfully delivered to the recipient.',
              isRead: false,
              icon: Icon(Icons.check_circle_outline, color: Color(0xff00c896)),
            ),
          ],
        ),
      ),
    );
  }
}
