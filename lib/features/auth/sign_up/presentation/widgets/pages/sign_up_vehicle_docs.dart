import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../../core/constants/app_values.dart';
import '../../../../../../core/enums/vehicle_type.dart';
import '../../../../../../core/helpers/helper_methods/spacing.dart';
import '../../../../../../core/helpers/helper_methods/validators.dart';
import '../../../../../../core/widgets/custom_text_field.dart';
import '../../../../../../core/widgets/expanded_drop_down.dart';
import '../../cubits/cubit/sign_up_cubit.dart';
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
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(
                parent: BouncingScrollPhysics(),
              ),
              children: [
                Center(
                  child: Text(
                    'auth.vehicle_documents'.tr(),
                    style: context.textTheme.displaySmall,
                  ),
                ),
                verticalSpace(AppSpacing.v8),
                CustomTextField(
                  hint: 'auth.palate_number'.tr(),
                  controller: cubit.palateNumberController,
                  inputType: TextInputType.name,
                  validate: (val) {
                    return Validators.validateEmpty(val);
                  },
                ),
                verticalSpace(AppSpacing.v8),
                ExpandedDropdown<VehicleType>(
                  hint: 'auth.vehicle_type'.tr(),
                  items: VehicleType.values,
                  itemLabelBuilder: (item) {
                    return item.name;
                  },
                  onChanged: (value) {
                    cubit.setVehicleType(value!);
                  },
                  selectedValue: state.vehicleType,
                ),
                verticalSpace(AppSpacing.v8),
                SignUpUploadImageHolder(
                  title: 'auth.upload_vehicle_license'.tr(),
                  onTap: () {},
                ),
                verticalSpace(100),
              ],
            ),
          );
        },
      ),
    );
  }
}
