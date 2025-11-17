import 'package:courier_app/core/constants/app_values.dart';
import 'package:courier_app/core/helpers/helper_methods/spacing.dart';
import 'package:courier_app/core/helpers/helper_methods/validators.dart';
import 'package:courier_app/core/theming/app_colors.dart';
import 'package:courier_app/core/widgets/app_text_button.dart';
import 'package:courier_app/core/widgets/custom_input_field.dart';
import 'package:courier_app/core/widgets/section_title.dart';
import 'package:courier_app/features/profile/presentation/edit_profile/widgets/edit_profile_avatar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/helpers/helper_methods/image_picker_service.dart';
import '../cubits/profile_cubit.dart';

class EditProfileBody extends StatelessWidget {
  const EditProfileBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileCubit, ProfileState>(
      builder: (context, state) {
        final cubit = context.read<ProfileCubit>();
        final isLoading = state is ProfileUpdating;

        return SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: AppPadding.p24,
              vertical: AppPadding.p16,
            ),
            child: Form(
              key: cubit.formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  EditProfileAvatar(
                    firstName: cubit.firstNameController.text,
                    lastName: cubit.lastNameController.text,
                    onTap: () async {
                      final imagePath = await ImagePickerService.pickImage(
                        context,
                      );
                      if (imagePath != null) {
                        cubit.setImagePath(imagePath);
                      }
                    },
                  ),
                  verticalSpace(24),

                  const SectionTitle(title: 'Personal Information'),
                  verticalSpace(16),

                  CustomInputField(
                    label: 'First Name',
                    controller: cubit.firstNameController,
                    validator: Validators.validateName,
                    prefixIcon: Icons.person_outline,
                  ),
                  verticalSpace(16),

                  CustomInputField(
                    label: 'Last Name',
                    controller: cubit.lastNameController,
                    validator: Validators.validateName,
                    prefixIcon: Icons.person_outline,
                  ),
                  verticalSpace(16),

                  CustomInputField(
                    label: 'Email',
                    controller: cubit.emailController,
                    validator: Validators.validateEmail,
                    prefixIcon: Icons.email_outlined,
                    inputType: TextInputType.emailAddress,
                  ),
                  verticalSpace(16),

                  CustomInputField(
                    label: 'Phone Number',
                    controller: cubit.phoneController,
                    validator: Validators.validatePhone,
                    prefixIcon: Icons.phone_outlined,
                    inputType: TextInputType.phone,
                  ),
                  verticalSpace(25),

                  AppTextButton(
                    buttonText: 'Save Changes',
                    isLoading: isLoading,
                    onPressed:
                        isLoading
                            ? () {}
                            : () {
                              cubit.updateProfile(context);
                            },
                    buttonHeight: 56.h,
                    borderRadius: AppRadius.kRadius12,
                  ),
                  verticalSpace(16),

                  AppTextButton(
                    buttonText: 'Cancel',
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    buttonHeight: 56.h,
                    borderRadius: AppRadius.kRadius12,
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
