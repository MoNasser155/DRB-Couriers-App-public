import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../core/theming/app_colors.dart';
import '../../../../../../core/theming/app_text_styles.dart';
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

    return BlocListener<SupportCubit, SupportState>(
      listener: (context, state) {
        if (state is SupportTicketCreated) {
          Navigator.pop(context);
        }
      },
      child: Dialog(
        backgroundColor: AppColors.darkSurface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
        ),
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
                        color: AppColors.primaryColor,
                        size: 28.sp,
                      ),
                      12.w.boxW,
                      Text(
                        'Create Support Ticket',
                        style: AppTextStyles.avenir18Medium.copyWith(
                          color: AppColors.white,
                        ),
                      ),
                    ],
                  ),
                  24.h.boxH,
                  CustomTextField(
                    controller: cubit.subjectController,
                    hint: 'Subject',
                    validate: (value) => Validators.validateEmpty(value),
                  ),
                  16.h.boxH,
                  CustomTextField(
                    controller: cubit.messageController,
                    hint: 'Describe your issue',
                    maxlines: 5,
                    validate: (value) => Validators.validateEmpty(value),
                  ),
                  24.h.boxH,
                  BlocBuilder<SupportCubit, SupportState>(
                    builder: (context, state) {
                      final isLoading = state is SupportCreatingTicket;

                      return Row(
                        children: [
                          Expanded(
                            child: TextButton(
                              onPressed:
                                  isLoading
                                      ? null
                                      : () => Navigator.pop(context),
                              child: Text(
                                'Cancel',
                                style: AppTextStyles.avenir14Regular.copyWith(
                                  color: AppColors.grey400,
                                ),
                              ),
                            ),
                          ),
                          12.w.boxW,
                          Expanded(
                            child: AppTextButton(
                              isLoading: isLoading,
                              buttonText: 'Submit',
                              onPressed: () {
                                if (!isLoading) {
                                  cubit.createTicket(context);
                                }
                              },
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
      ),
    );
  }
}
