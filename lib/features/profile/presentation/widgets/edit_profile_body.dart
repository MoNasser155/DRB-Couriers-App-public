import 'package:courier_app/core/extensions/custom_sizedbox.dart';
import 'package:courier_app/core/helpers/base_extensions/context/padding.dart';
import 'package:courier_app/core/helpers/helper_methods/validators.dart';
import 'package:courier_app/core/theming/app_colors.dart';
import 'package:courier_app/core/theming/app_text_styles.dart';
import 'package:courier_app/core/widgets/app_text_button.dart';
import 'package:courier_app/core/widgets/custom_snakbar.dart';
import 'package:courier_app/core/widgets/custom_text_field.dart';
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
        padding: context.symmetric(horizontal: 24.w, vertical: 16.h),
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
              24.h.boxH,

              sectionTitle('Personal Information'),
              16.h.boxH,

              customInputFieldPart(
                label: 'First Name',
                controller: _firstNameController,
                validator: Validators.validateName,
                prefixIcon: Icons.person_outline,
              ),
              16.h.boxH,

              customInputFieldPart(
                label: 'Last Name',
                controller: _lastNameController,
                validator: Validators.validateName,
                prefixIcon: Icons.person_outline,
              ),
              16.h.boxH,

              customInputFieldPart(
                label: 'Email',
                controller: _emailController,
                validator: Validators.validateEmail,
                prefixIcon: Icons.email_outlined,
                inputType: TextInputType.emailAddress,
              ),
              16.h.boxH,

              customInputFieldPart(
                label: 'Phone Number',
                controller: _phoneController,
                validator: Validators.validatePhone,
                prefixIcon: Icons.phone_outlined,
                inputType: TextInputType.phone,
              ),
              20.h.boxH,

              sectionTitle('Address Information'),
              14.h.boxH,

              customInputFieldPart(
                label: 'Address',
                controller: _addressController,
                validator: Validators.validateEmpty,
                prefixIcon: Icons.location_on_outlined,
                maxLines: 3,
              ),
              25.h.boxH,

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
                borderRadius: 12.r,
              ),
              16.h.boxH,

              AppTextButton(
                buttonText: 'Cancel',
                onPressed: () {
                  Navigator.pop(context);
                },
                buttonHeight: 56.h,
                borderRadius: 12.r,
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

  Widget sectionTitle(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        title,
        style: AppTextStyles.avenir24Bold.copyWith(
          color: AppColors.primaryColor,
          fontSize: 20.sp,
        ),
      ),
    );
  }

  Widget customInputFieldPart({
    required String label,
    required TextEditingController controller,
    String? Function(String?)? validator,
    IconData? prefixIcon,
    TextInputType? inputType,
    int? maxLines,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextStyles.avenir14Regular.copyWith(
            color: AppColors.grey400,
          ),
        ),
        6.h.boxH,
        CustomTextField(
          controller: controller,
          validate: validator,
          inputType: inputType,
          maxlines: maxLines ?? 1,
          prefix:
              prefixIcon != null
                  ? Icon(prefixIcon, color: AppColors.primaryColor, size: 20.sp)
                  : null,
          fillColor: AppColors.darkSurface,
          borderRadius: BorderRadius.circular(12.r),
        ),
      ],
    );
  }
}
