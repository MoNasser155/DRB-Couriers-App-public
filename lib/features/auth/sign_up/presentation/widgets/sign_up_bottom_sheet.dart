import 'package:courier_app/core/helpers/base_extensions/context/navigation.dart';
import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/constants/app_values.dart';
import '../../../../../core/enums/state_status.dart';
import '../../../../../core/helpers/helper_methods/spacing.dart';
import '../../../../../core/routing/routes.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../../../../core/widgets/app_text_button.dart';
import '../cubits/cubit/sign_up_cubit.dart';

class SignUpBottomSheet extends StatelessWidget {
  const SignUpBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SignUpCubit, SignUpState>(
      buildWhen:
          (previous, current) =>
              previous.currentPage != current.currentPage ||
              previous.status != current.status,
      builder: (context, state) {
        final cubit = context.read<SignUpCubit>();
        return Container(
          padding: EdgeInsets.symmetric(
            horizontal: AppPadding.pf20,
            vertical: AppPadding.pf16,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            spacing: AppSpacing.v8,
            children: [
              Row(
                children: [
                  Visibility(
                    visible: state.currentPage != 0,
                    child: Expanded(
                      child: AppTextButton(
                        isLoading: state.status == StateStatus.loading,
                        buttonText: 'auth.previous'.tr(),
                        onPressed: () {
                          cubit.previousPage();
                        },
                      ),
                    ),
                  ),
                  Visibility(
                    visible: state.currentPage != 0,
                    child: horizontalSpace(8),
                  ),
                  Expanded(
                    child: AppTextButton(
                      isLoading: state.status == StateStatus.loading,
                      buttonText: 'auth.continue'.tr(),
                      onPressed: () {
                        cubit.nextPage(context);
                      },
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: AppSpacing.h4,
                children: [
                  Text(
                    'auth.already_have_an_account'.tr(),
                    style: context.textTheme.bodyMedium,
                  ),
                  InkWell(
                    onTap: () {
                      context.pushNamed(Routes.loginScreen);
                    },
                    child: Text(
                      'onboarding.sign_in'.tr(),
                      style: context.textTheme.bodyMedium!.copyWith(
                        color: AppColors.primaryColor,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
