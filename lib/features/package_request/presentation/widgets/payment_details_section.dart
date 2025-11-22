import 'package:courier_app/core/extensions/custom_sizedbox.dart';
import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:courier_app/features/packages_screen/data/entities/package_entity.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PaymentDetailsSection extends StatelessWidget {
  const PaymentDetailsSection({super.key, required this.packageEntity});
  final PackageEntity packageEntity;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'packages.payment'.tr(),
              style: context.textTheme.titleMedium!.copyWith(
                color: context.colorScheme.onPrimary,
              ),
            ),
            8.h.boxH,
            Text(
              packageEntity.paymentMethod,
              style: context.textTheme.bodyMedium,
            ),
          ],
        ),
        Spacer(flex: 3),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'packages.fee'.tr(),
              style: context.textTheme.titleMedium!.copyWith(
                color: context.colorScheme.secondaryFixed.withValues(
                  alpha: 0.8,
                ),
              ),
            ),
            8.h.boxH,
            Text(
              '${packageEntity.price}',
              style: context.textTheme.bodyLarge!.copyWith(
                color: context.colorScheme.secondary,
              ),
            ),
          ],
        ),
        Spacer(flex: 2),
      ],
    );
  }
}
