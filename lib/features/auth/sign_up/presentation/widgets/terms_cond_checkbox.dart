import 'package:courier_app/core/helpers/base_extensions/context/navigation.dart';
import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:courier_app/core/routing/routes.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/helpers/helper_methods/spacing.dart';
import '../../../../../core/theming/app_colors.dart';
import '../cubits/cubit/sign_up_cubit.dart';

class TermsCondCheckBox extends StatelessWidget {
  const TermsCondCheckBox({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SignUpCubit, SignUpState>(
      buildWhen: (previous, current) {
        return previous.isAcceptTerms != current.isAcceptTerms;
      },
      builder: (context, state) {
        final cubit = SignUpCubit.get(context);
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Checkbox(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(6),
              ),

              side: BorderSide(
                width: 1.5,
                color: context.colorScheme.secondaryFixed,
              ),
              activeColor: AppColors.primaryColor,
              visualDensity: const VisualDensity(
                vertical: VisualDensity.minimumDensity,
                horizontal: VisualDensity.minimumDensity,
              ),
              value: state.isAcceptTerms,
              onChanged: (value) {
                cubit.toggleAcceptTerms();
              },
            ),
            Expanded(
              child: Column(
                children: [
                  verticalSpace(6),
                  Text.rich(
                    TextSpan(
                      text: 'By checking this box, you agree to our ',
                      style: context.textTheme.bodyMedium,
                      children: [
                        TextSpan(
                          text: 'Terms & Conditions.',
                          style: context.textTheme.bodyMedium!.copyWith(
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
                          style: context.textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
