import 'package:courier_app/core/extensions/custom_sizedbox.dart';
import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:courier_app/features/packages_screen/data/entities/package_entity.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ReceipientSection extends StatelessWidget {
  const ReceipientSection({super.key, required this.packageEntity});
  final PackageEntity packageEntity;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'packages.receipient_contact_number'.tr(),
          style: context.textTheme.titleMedium!.copyWith(
            color: context.colorScheme.onPrimary,
          ),
        ),
        8.h.boxH,
        Text(
          packageEntity.recipientInfo.phone,
          style: context.textTheme.bodyMedium,
        ),
      ],
    );
  }
}
