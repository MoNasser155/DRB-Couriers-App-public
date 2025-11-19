import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/widgets/custom_list_tile.dart';

class PaymentOptionTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;

  const PaymentOptionTile({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return CustomListTile(
      icon: icon,
      title: title,
      subtitle: subtitle,
      onTap: onTap,
      padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 8.w),
      titleStyle: context.textTheme.titleMedium!.copyWith(
        color: context.colorScheme.onPrimary,
      ),
      subtitleStyle: context.textTheme.bodySmall!.copyWith(
        color: context.colorScheme.secondaryFixed,
      ),
    );
  }
}
