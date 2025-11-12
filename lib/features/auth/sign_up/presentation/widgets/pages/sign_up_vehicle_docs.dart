import 'package:flutter/material.dart';
import '../../../../../../core/constants/app_values.dart';
import '../../../../../../core/enums/vehicle_type.dart';
import '../../../../../../core/theming/app_text_styles.dart';
import '../../../../../../core/widgets/custom_text_field.dart';
import '../../../../../../core/widgets/expanded_drop_down.dart';
import '../sign_up_upload_image_holder.dart';

class SignUpVehicleDocs extends StatelessWidget {
  const SignUpVehicleDocs({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppPadding.pf20),
      child: Column(
        spacing: AppSpacing.v8,
        children: [
          Center(
            child: Text(
              'Vehicle Documents',
              style: AppTextStyles.avenir25Black,
            ),
          ),
          CustomTextField(hint: 'palate number', inputType: TextInputType.name),
          ExpandedDropdown<VehicleType>(
            hint: 'Vehicle type',
            items: VehicleType.values,
            itemLabelBuilder: (item) {
              return item.name;
            },
            onChanged: (value) {},
          ),
          SignUpUploadImageHolder(
            title: 'Upload vehicle license',
            onTap: () {},
          ),
          SignUpUploadImageHolder(
            title: 'Upload vehicle registration',
            onTap: () {},
          ),
        ],
      ),
    );
  }
}
