import 'package:flutter/material.dart';
import '../../../../../../core/constants/app_values.dart';
import '../../../../../../core/theming/app_text_styles.dart';
import '../../../../../../core/widgets/custom_text_field.dart';
import '../sign_up_upload_image_holder.dart';
import '../terms_cond_checkbox.dart';

class SignUpPersonalDocs extends StatelessWidget {
  const SignUpPersonalDocs({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppPadding.pf20),
      child: Column(
        spacing: AppSpacing.v8,
        children: [
          Center(
            child: Text(
              'Personal Documents',
              style: AppTextStyles.avenir25Black,
            ),
          ),
          CustomTextField(hint: 'Full name', inputType: TextInputType.name),
          SignUpUploadImageHolder(title: 'Upload National ID', onTap: () {}),
          SignUpUploadImageHolder(title: 'Upload license paper', onTap: () {}),
          TermsCondCheckBox(onChanged: (val) {}),
        ],
      ),
    );
  }
}
