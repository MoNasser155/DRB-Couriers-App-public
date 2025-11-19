import 'package:courier_app/core/widgets/custom_text_field.dart';
import 'package:courier_app/features/profile/presentation/edit_vehicle/presentation/widgets/vehicle_type_grid.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../../core/constants/app_values.dart';
import '../../../../../../core/helpers/helper_methods/spacing.dart';
import '../../../../../../core/helpers/helper_methods/validators.dart';
import '../../../../../../core/theming/app_colors.dart';
import '../../../../../../core/widgets/app_text_button.dart';
import '../../../../../../core/widgets/section_title.dart';
import '../cubits/vehicle_cubit.dart';

class VehicleInfoBody extends StatelessWidget {
  const VehicleInfoBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<VehicleCubit, VehicleState>(
      builder: (context, state) {
        final cubit = context.read<VehicleCubit>();

        if (state is VehicleInitial) {
          cubit.loadVehicleInfo();
        }

        final isLoading = state is VehicleUpdating;

        return SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: AppPadding.p24,
              vertical: AppPadding.p20,
            ),
            child: Form(
              key: cubit.formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SectionTitle(title: 'Vehicle Type'),
                  verticalSpace(16),
                  VehicleTypeGrid(
                    selected: cubit.selectedVehicleType,
                    onSelected: (type) {
                      cubit.setVehicleType(type);
                    },
                  ),
                  verticalSpace(24),

                  const SectionTitle(title: 'Vehicle Details'),
                  verticalSpace(12),

                  CustomTextField(
                    hint: 'Vehicle Number',
                    controller: cubit.vehicleNumberController,
                    validate: (val) {
                      return Validators.validateEmpty(val);
                    },
                    prefix: Icon(
                      Icons.directions_car_outlined,
                      color: AppColors.primaryColor,
                      size: 20.sp,
                    ),
                  ),

                  // CustomInputField(
                  //   label: 'Vehicle Number',
                  //   controller: cubit.vehicleNumberController,
                  //   validator: Validators.validateEmpty,
                  //   hint: 'e.g., ABC-1234',
                  //   prefixIcon: Icons.directions_car_outlined,
                  // ),
                  verticalSpace(12),

                  CustomTextField(
                    hint: 'License Number',
                    controller: cubit.licenseNumberController,
                    validate: (val) {
                      return Validators.validateEmpty(val);
                    },
                    prefix: Icon(
                      Icons.badge_outlined,
                      color: AppColors.primaryColor,
                      size: 20.sp,
                    ),
                  ),

                  // CustomInputField(
                  //   label: 'License Number',
                  //   controller: cubit.licenseNumberController,
                  //   validator: Validators.validateEmpty,
                  //   hint: 'Driver license number',
                  //   prefixIcon: Icons.badge_outlined,
                  // ),
                  verticalSpace(30),
                  AppTextButton(
                    buttonText: 'Save Changes',
                    isLoading: isLoading,
                    onPressed:
                        isLoading
                            ? () {}
                            : () {
                              cubit.updateVehicleInfo(context);
                            },
                  ),
                  verticalSpace(12),
                  AppTextButton(
                    buttonText: 'Cancel',
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    backgroundColor: Colors.transparent,
                    borderColor: AppColors.primaryColor,
                    textColor: AppColors.primaryColor,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
