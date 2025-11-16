import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../../core/constants/app_values.dart';
import '../../../../../../core/helpers/helper_methods/validators.dart';
import '../../../../../../core/theming/app_text_styles.dart';
import '../../../../../../core/widgets/custom_text_field.dart';
import '../../cubits/cubit/sign_up_cubit.dart';
import '../sign_up_upload_image_holder.dart';
import '../terms_cond_checkbox.dart';

class SignUpPersonalDocs extends StatelessWidget {
  const SignUpPersonalDocs({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppPadding.pf20),
      child: BlocBuilder<SignUpCubit, SignUpState>(
        buildWhen: (previous, current) {
          return previous.currentPage != current.currentPage;
        },
        builder: (context, state) {
          final cubit = SignUpCubit.get(context);
          return Form(
            key: cubit.personalDocsFormKey,
            child: Column(
              spacing: AppSpacing.v8,
              children: [
                Center(
                  child: Text(
                    'Personal Documents',
                    style: AppTextStyles.avenir25Black,
                  ),
                ),
                CustomTextField(
                  hint: 'National ID',
                  inputType: TextInputType.phone,
                  controller: cubit.nationalIdController,
                  validate: (val) {
                    return Validators.validateNationalID(val);
                  },
                ),
                CustomTextField(
                  hint: 'License Number',
                  inputType: TextInputType.name,
                  controller: cubit.licenseNumberController,
                  validate: (val) {
                    return Validators.validateEmpty(val);
                  },
                ),
                SignUpUploadImageHolder(
                  title: 'Upload National ID',
                  onTap: () {},
                ),
                SignUpUploadImageHolder(
                  title: 'Upload license paper',
                  onTap: () {},
                ),
                TermsCondCheckBox(
                  onChanged: (val) {
                    cubit.toggleAcceptTerms();
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
