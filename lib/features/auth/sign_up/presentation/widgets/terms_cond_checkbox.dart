import 'package:courier_app/core/helpers/base_extensions/context/navigation.dart';
import 'package:courier_app/core/routing/routes.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import '../../../../../core/helpers/helper_methods/spacing.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../../../../core/theming/app_text_styles.dart';

class TermsCondCheckBox extends StatefulWidget {
  const TermsCondCheckBox({super.key, required this.onChanged});
  final void Function(bool?)? onChanged;
  @override
  State<TermsCondCheckBox> createState() => _TermsCondCheckBoxState();
}

class _TermsCondCheckBoxState extends State<TermsCondCheckBox> {
  bool isChecked = false;
  @override
  void initState() {
    isChecked = false;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Checkbox(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),

          side: const BorderSide(width: 1.5, color: Color(0xffDDDFDF)),
          activeColor: AppColors.primaryColor,
          visualDensity: const VisualDensity(
            vertical: VisualDensity.minimumDensity,
            horizontal: VisualDensity.minimumDensity,
          ),
          value: isChecked,
          onChanged: (value) {
            widget.onChanged?.call(value);
            setState(() {
              isChecked = value!;
            });
          },
        ),
        Expanded(
          child: Column(
            children: [
              verticalSpace(6),
              Text.rich(
                TextSpan(
                  text: 'By checking this box, you agree to our ',
                  style: AppTextStyles.avenir14Regular,
                  children: [
                    TextSpan(
                      text: 'Terms & Conditions.',
                      style: AppTextStyles.avenir14Regular.copyWith(
                        color: AppColors.primaryColor,
                        decoration: TextDecoration.underline,
                        decorationColor: AppColors.primaryColor,
                      ),
                      recognizer:
                          TapGestureRecognizer()
                            ..onTap = () {
                              context.pushNamed(
                                Routes.termsAndConditionsScreen,
                              );
                            },
                    ),
                    TextSpan(
                      text:
                          'That all information provided is true and Snap or its representatives may contact me via any of the provided channels.',
                      style: AppTextStyles.avenir14Regular,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
