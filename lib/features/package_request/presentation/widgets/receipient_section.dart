import 'package:courier_app/core/extensions/custom_sizedbox.dart';
import 'package:courier_app/core/theming/app_text_styles.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ReceipientSection extends StatelessWidget {
  const ReceipientSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Receipient contact number', style: AppTextStyles.avenir15Bold),
        8.h.boxH,
        Text('08012345678', style: AppTextStyles.avenir14Regular),
      ],
    );
  }
}
