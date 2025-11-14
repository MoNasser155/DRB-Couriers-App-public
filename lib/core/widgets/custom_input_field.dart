import 'package:courier_app/core/constants/app_values.dart';
import 'package:courier_app/core/helpers/helper_methods/spacing.dart';
import 'package:courier_app/core/theming/app_colors.dart';
import 'package:courier_app/core/theming/app_text_styles.dart';
import 'package:courier_app/core/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';

class CustomInputField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final String? hint;
  final IconData? prefixIcon;
  final TextInputType? inputType;
  final int? maxLines;
  final Color? labelColor;
  final Color? fillColor;

  const CustomInputField({
    super.key,
    required this.label,
    required this.controller,
    this.validator,
    this.hint,
    this.prefixIcon,
    this.inputType,
    this.maxLines,
    this.labelColor,
    this.fillColor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextStyles.avenir14Regular.copyWith(
            color: labelColor ?? AppColors.grey400,
          ),
        ),
        verticalSpace(8),
        CustomTextField(
          controller: controller,
          validate: validator,
          hint: hint,
          inputType: inputType,
          maxlines: maxLines ?? 1,
          prefix:
              prefixIcon != null
                  ? Icon(
                    prefixIcon,
                    color: AppColors.primaryColor,
                    size: AppSize.s20,
                  )
                  : null,
          fillColor: fillColor ?? AppColors.darkSurface,
          borderRadius: BorderRadius.circular(AppRadius.kRadius12),
        ),
      ],
    );
  }
}
