import 'package:courier_app/core/constants/app_values.dart';
import 'package:courier_app/core/helpers/helper_methods/spacing.dart';
import 'package:courier_app/core/helpers/helper_methods/validators.dart';
import 'package:courier_app/core/theming/app_colors.dart';
import 'package:courier_app/core/widgets/app_text_button.dart';
import 'package:courier_app/core/widgets/custom_input_field.dart';
import 'package:courier_app/core/widgets/custom_snakbar.dart';
import 'package:courier_app/core/widgets/section_title.dart';
import 'package:courier_app/features/profile/presentation/widgets/edit_profile_avatar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EditProfileBody extends StatefulWidget {
  const EditProfileBody({super.key});

  @override
  State<EditProfileBody> createState() => _EditProfileBodyState();
}

class _EditProfileBodyState extends State<EditProfileBody> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();

  @override
  void initState() {
    super.initState();

    _firstNameController.text = 'Nourhan';
    _lastNameController.text = 'Ayman';
    _emailController.text = 'nour@gmail.com';
    _phoneController.text = '+20123456789';
    _addressController.text = 'Cairo, Egypt';
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: AppPadding.p24,
          vertical: AppPadding.p16,
        ),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              EditProfileAvatar(
                firstName: _firstNameController.text,
                lastName: _lastNameController.text,
                onTap: () {},
              ),
              verticalSpace(24),

              const SectionTitle(title: 'Personal Information'),
              verticalSpace(16),

              CustomInputField(
                label: 'First Name',
                controller: _firstNameController,
                validator: Validators.validateName,
                prefixIcon: Icons.person_outline,
              ),
              verticalSpace(16),

              CustomInputField(
                label: 'Last Name',
                controller: _lastNameController,
                validator: Validators.validateName,
                prefixIcon: Icons.person_outline,
              ),
              verticalSpace(16),

              CustomInputField(
                label: 'Email',
                controller: _emailController,
                validator: Validators.validateEmail,
                prefixIcon: Icons.email_outlined,
                inputType: TextInputType.emailAddress,
              ),
              verticalSpace(16),

              CustomInputField(
                label: 'Phone Number',
                controller: _phoneController,
                validator: Validators.validatePhone,
                prefixIcon: Icons.phone_outlined,
                inputType: TextInputType.phone,
              ),
              verticalSpace(20),

              const SectionTitle(title: 'Address Information'),
              verticalSpace(14),

              CustomInputField(
                label: 'Address',
                controller: _addressController,
                validator: Validators.validateEmpty,
                prefixIcon: Icons.location_on_outlined,
                maxLines: 3,
              ),
              verticalSpace(25),

              AppTextButton(
                buttonText: 'Save Changes',
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    showSuccessSnackBar(
                      context,
                      'Profile updated successfully',
                    );
                  }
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
  }
}
