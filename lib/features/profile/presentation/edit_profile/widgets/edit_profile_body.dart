import 'package:courier_app/core/constants/app_values.dart';
import 'package:courier_app/core/helpers/helper_methods/spacing.dart';
import 'package:courier_app/core/helpers/helper_methods/validators.dart';
import 'package:courier_app/core/theming/app_colors.dart';
import 'package:courier_app/core/widgets/app_text_button.dart';
import 'package:courier_app/core/widgets/custom_text_field.dart';
import 'package:courier_app/core/widgets/section_title.dart';
import 'package:courier_app/features/profile/presentation/edit_profile/widgets/edit_profile_avatar.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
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
                mainAxisAlignment: MainAxisAlignment.start,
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

                  SectionTitle(title: 'profile.personal_information'.tr()),
                  verticalSpace(12),
                  CustomTextField(
                    hint: 'profile.first_name'.tr(),
                    controller: cubit.firstNameController,
                    validate: (val) {
                      return Validators.validateName(val);
                    },
                    prefix: Icon(
                      Icons.person_outline,
                      color: AppColors.primaryColor,
                      size: AppSize.s20,
                    ),
                  ),
                  verticalSpace(12),

                  CustomTextField(
                    hint: 'profile.last_name'.tr(),
                    controller: cubit.lastNameController,
                    validate: (val) {
                      return Validators.validateName(val);
                    },
                    prefix: Icon(
                      Icons.person_outline,
                      color: AppColors.primaryColor,
                      size: AppSize.s20,
                    ),
                  ),
                  verticalSpace(12),
                  CustomTextField(
                    hint: 'profile.email'.tr(),
                    controller: cubit.emailController,
                    validate: (val) {
                      return Validators.validateEmail(val);
                    },
                    prefix: Icon(
                      Icons.email_outlined,
                      color: AppColors.primaryColor,
                      size: AppSize.s20,
                    ),
                  ),
                  verticalSpace(12),
                  CustomTextField(
                    hint: 'profile.phone_number'.tr(),
                    controller: cubit.phoneController,
                    validate: (val) {
                      return Validators.validatePhone(val);
                    },
                    prefix: Icon(
                      Icons.phone_outlined,
                      color: AppColors.primaryColor,
                      size: AppSize.s20,
                    ),
                  ),
                  verticalSpace(25),
                  AppTextButton(
                    buttonText: 'profile.save_changes'.tr(),
                    isLoading: isLoading,
                    onPressed:
                        isLoading
                            ? () {}
                            : () {
                              cubit.updateProfile(context);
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
