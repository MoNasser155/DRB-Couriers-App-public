import 'package:courier_app/core/extensions/custom_sizedbox.dart';
import 'package:courier_app/core/theming/app_colors.dart';
import 'package:courier_app/core/theming/app_text_styles.dart';
import 'package:courier_app/features/packages_screen/data/entities/package_entity.dart';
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
            Text('Payment', style: AppTextStyles.avenir15Bold),
            8.h.boxH,
            Text(
              packageEntity.paymentMethod,
              style: AppTextStyles.avenir14Regular,
            ),
          ],
        ),
        Spacer(flex: 3),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Fee :',
              style: AppTextStyles.avenir14Regular.copyWith(
                color: AppColors.grey600,
              ),
            ),
            8.h.boxH,
            Text(
              ' ${packageEntity.price}',
              style: AppTextStyles.avenir15Bold.copyWith(
                color: AppColors.primaryColor,
              ),
            ),
          ],
        ),
        Spacer(flex: 2),
      ],
    );
  }
}
