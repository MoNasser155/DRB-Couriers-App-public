import 'package:courier_app/features/profile/presentation/support/presentation/widgets/support_ticket_card.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../core/extensions/custom_sizedbox.dart';
import '../../../../../../core/helpers/base_extensions/context/theme_extensions.dart';
import '../../../../../../core/theming/app_colors.dart';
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
                  color: context.colorScheme.error,
                ),
                16.h.boxH,
                Text(
                  state.message,
                  style: context.textTheme.titleMedium?.copyWith(
                    color: context.colorScheme.onSurface,
                  ),
                  textAlign: TextAlign.center,
                ),
                16.h.boxH,
                ElevatedButton(
                  onPressed: () => cubit.loadUserTickets(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: context.colorScheme.primary,
                  ),
                  child: Text('profile.retry'.tr()),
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
                Icon(
                  Icons.support_agent,
                  size: 64,
                  color: context.colorScheme.onSurface.withValues(alpha: 0.4),
                ),
                16.h.boxH,
                Text(
                  'profile.no_support_tickets'.tr(),
                  style: context.textTheme.titleMedium?.copyWith(
                    color: context.colorScheme.onSurface.withValues(alpha: 0.6),
                  ),
                ),
                8.h.boxH,
                Text(
                  'profile.create_ticket_help'.tr(),
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: context.colorScheme.secondaryFixed,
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
