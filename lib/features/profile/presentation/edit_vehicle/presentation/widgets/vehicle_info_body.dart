import 'package:courier_app/core/widgets/custom_text_field.dart';
import 'package:courier_app/features/profile/presentation/edit_vehicle/presentation/widgets/vehicle_type_grid.dart';
import 'package:easy_localization/easy_localization.dart';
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
                  SectionTitle(title: 'profile.vehicle_type'.tr()),
                  verticalSpace(16),
                  VehicleTypeGrid(
                    selected: cubit.selectedVehicleType,
                    onSelected: (type) {
                      cubit.setVehicleType(type);
                    },
                  ),
                  verticalSpace(24),

                  SectionTitle(title: 'profile.vehicle_details'.tr()),
                  verticalSpace(12),

                  CustomTextField(
                    hint: 'profile.vehicle_number'.tr(),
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

                  verticalSpace(12),

                  CustomTextField(
                    hint: 'profile.license_number'.tr(),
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

                  verticalSpace(30),
                  AppTextButton(
                    buttonText: 'profile.save_changes'.tr(),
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
                    buttonText: 'profile.cancel'.tr(),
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
