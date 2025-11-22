import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:courier_app/core/helpers/helper_methods/spacing.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../../core/constants/app_values.dart';
import '../../../../../../core/helpers/helper_methods/validators.dart';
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
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(
                parent: BouncingScrollPhysics(),
              ),
              children: [
                Center(
                  child: Text(
                    'auth.personal_documents'.tr(),
                    style: context.textTheme.displaySmall,
                  ),
                ),
                verticalSpace(AppSpacing.v8),
                CustomTextField(
                  hint: 'auth.national_id'.tr(),
                  inputType: TextInputType.phone,
                  controller: cubit.nationalIdController,
                  validate: (val) {
                    return Validators.validateNationalID(val);
                  },
                ),
                verticalSpace(AppSpacing.v8),
                CustomTextField(
                  hint: 'auth.license_number'.tr(),
                  inputType: TextInputType.name,
                  controller: cubit.licenseNumberController,
                  validate: (val) {
                    return Validators.validateEmpty(val);
                  },
                ),
                verticalSpace(AppSpacing.v8),
                SignUpUploadImageHolder(
                  title: 'auth.upload_national_id'.tr(),
                  onTap: () {},
                ),
                verticalSpace(AppSpacing.v8),
                SignUpUploadImageHolder(
                  title: 'auth.upload_license_paper'.tr(),
                  onTap: () {},
                ),
                verticalSpace(AppSpacing.v8),
                TermsCondCheckBox(),
                verticalSpace(120),
              ],
            ),
          );
        },
      ),
    );
  }
}
