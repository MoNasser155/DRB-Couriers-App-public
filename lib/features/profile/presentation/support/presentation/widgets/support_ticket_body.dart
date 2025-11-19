import 'package:courier_app/features/profile/presentation/support/presentation/widgets/support_ticket_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../core/extensions/custom_sizedbox.dart';
import '../../../../../../core/theming/app_colors.dart';
import '../../../../../../core/theming/app_text_styles.dart';
import '../../../../../../core/widgets/custom_refresh_indicator.dart';
import '../cubit/support_cubit.dart';

class SupportTicketBody extends StatelessWidget {
  const SupportTicketBody({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SupportCubit>();
    return BlocBuilder<SupportCubit, SupportState>(
      builder: (context, state) {
        if (state is SupportLoading) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.primaryColor),
          );
        }

        if (state is SupportError) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.error_outline,
                  size: 64,
                  color: AppColors.errorColor,
                ),
                16.h.boxH,
                Text(
                  state.message,
                  style: AppTextStyles.avenir16Regular.copyWith(
                    color: AppColors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
                16.h.boxH,
                ElevatedButton(
                  onPressed: () => cubit.loadUserTickets(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryColor,
                  ),
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
        }

        if (cubit.tickets.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.support_agent, size: 64, color: AppColors.grey400),
                16.h.boxH,
                Text(
                  'No support tickets yet',
                  style: AppTextStyles.avenir16Regular.copyWith(
                    color: AppColors.grey400,
                  ),
                ),
                8.h.boxH,
                Text(
                  'Create a ticket to get help',
                  style: AppTextStyles.avenir14Regular.copyWith(
                    color: AppColors.grey500,
                  ),
                ),
              ],
            ),
          );
        }

        return CustomRefreshIndicator(
          onRefresh: () => cubit.loadUserTickets(),
          child: ListView.builder(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
            itemCount: cubit.tickets.length,
            itemBuilder: (context, index) {
              final ticket = cubit.tickets[index];
              return SupportTicketCard(ticket: ticket);
            },
          ),
        );
      },
    );
  }
}
