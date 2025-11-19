import 'package:courier_app/features/auth/sign_up/presentation/cubits/cubit/sign_up_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../../core/constants/app_values.dart';
import '../../../../../../core/enums/vehicle_type.dart';
import '../../../../../../core/helpers/helper_methods/validators.dart';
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
      child: BlocBuilder<SignUpCubit, SignUpState>(
        builder: (context, state) {
          final cubit = SignUpCubit.get(context);
          return Form(
            key: cubit.vehicleDocsFormKey,
            child: Column(
              spacing: AppSpacing.v8,
              children: [
                Center(
                  child: Text(
                    'Vehicle Documents',
                    style: AppTextStyles.avenir25Black,
                  ),
                ),
                CustomTextField(
                  hint: 'palate number',
                  controller: cubit.palateNumberController,
                  inputType: TextInputType.name,
                  validate: (val) {
                    return Validators.validateEmpty(val);
                  },
                ),
                ExpandedDropdown<VehicleType>(
                  hint: 'Vehicle type',
                  items: VehicleType.values,
                  itemLabelBuilder: (item) {
                    return item.name;
                  },
                  onChanged: (value) {
                    cubit.setVehicleType(value!);
                  },
                  selectedValue: state.vehicleType,
                ),
                SignUpUploadImageHolder(
                  title: 'Upload vehicle license',
                  onTap: () {},
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
