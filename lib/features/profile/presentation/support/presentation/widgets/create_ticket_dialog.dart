import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../core/helpers/base_extensions/context/theme_extensions.dart';
import '../../../../../../core/extensions/custom_sizedbox.dart';
import '../../../../../../core/helpers/helper_methods/validators.dart';
import '../../../../../../core/widgets/custom_text_field.dart';
import '../../../../../../core/widgets/app_text_button.dart';
import '../cubit/support_cubit.dart';

class CreateTicketDialog extends StatelessWidget {
  const CreateTicketDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SupportCubit>();

    return Dialog(
      backgroundColor: context.containerColors.card,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(24.w),
          child: Form(
            key: cubit.formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.support_agent,
                      color: context.colorScheme.primary,
                      size: 28.sp,
                    ),
                    12.w.boxW,
                    Text(
                      'profile.create_support_ticket'.tr(),
                      style: context.textTheme.headlineSmall?.copyWith(
                        color: context.colorScheme.onSurface,
                      ),
                    ),
                  ],
                ),
                24.h.boxH,
                CustomTextField(
                  controller: cubit.subjectController,
                  hint: 'profile.subject'.tr(),
                  validate: Validators.validateEmpty,
                ),
                16.h.boxH,
                CustomTextField(
                  controller: cubit.messageController,
                  hint: 'profile.describe_issue'.tr(),
                  maxlines: 5,
                  validate: Validators.validateEmpty,
                ),
                24.h.boxH,
                BlocConsumer<SupportCubit, SupportState>(
                  listener: (context, state) {
                    if (state is SupportTicketCreated) {
                      Navigator.pop(context);
                    }
                  },
                  builder: (context, state) {
                    final isLoading = state is SupportCreatingTicket;

                    return Row(
                      children: [
                        Expanded(
                          child: TextButton(
                            onPressed:
                                isLoading ? null : () => Navigator.pop(context),
                            child: Text(
                              'profile.cancel'.tr(),
                              style: context.textTheme.bodyMedium?.copyWith(
                                color: context.colorScheme.secondaryFixed,
                              ),
                            ),
                          ),
                        ),
                        12.w.boxW,
                        Expanded(
                          child: AppTextButton(
                            isLoading: isLoading,
                            buttonText: 'profile.submit'.tr(),

                            onPressed:
                                isLoading
                                    ? () {}
                                    : () => cubit.createTicket(context),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
