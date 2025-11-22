import 'package:courier_app/core/helpers/base_extensions/context/navigation.dart';
import 'package:courier_app/core/widgets/app_text_button.dart';
import 'package:courier_app/core/widgets/custom_list_tile.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../core/helpers/base_extensions/context/padding.dart';
import '../../../../../../core/helpers/base_extensions/context/theme_extensions.dart';
import '../../../../../../core/extensions/custom_sizedbox.dart';
import '../../../../data/models/support_ticket_model.dart';

class TicketDetailDialog extends StatelessWidget {
  final SupportTicketModel ticket;

  const TicketDetailDialog({super.key, required this.ticket});

  @override
  Widget build(BuildContext context) {
    final isResolved = ticket.isResolved ?? false;
    final statusColor = isResolved ? Colors.green : Colors.orange;

    String formatDate(String? dateString) {
      if (dateString == null) return 'profile.na'.tr();
      try {
        return DateFormat(
          'MMM dd, yyyy HH:mm',
        ).format(DateTime.parse(dateString));
      } catch (_) {
        return 'profile.na'.tr();
      }
    }

    return Dialog(
      backgroundColor: context.containerColors.card,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
      child: SingleChildScrollView(
        child: Padding(
          padding: context.all(24.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'profile.ticket_details'.tr(),
                    style: context.textTheme.headlineSmall?.copyWith(
                      color: context.colorScheme.onSurface,
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 12.w,
                      vertical: 6.h,
                    ),
                    decoration: BoxDecoration(
                      color: statusColor.shade100,
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          isResolved ? Icons.check_circle : Icons.pending,
                          size: 16.sp,
                          color: statusColor.shade700,
                        ),
                        4.w.boxW,
                        Text(
                          isResolved
                              ? 'profile.resolved'.tr()
                              : 'profile.pending'.tr(),
                          style: context.textTheme.titleSmall?.copyWith(
                            color: statusColor.shade700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              CustomListTile(
                title: 'profile.ticket_id'.tr(),
                subtitle: ticket.ticketId ?? 'profile.na'.tr(),
                leading: Icon(
                  Icons.confirmation_number,
                  color: context.colorScheme.onSurface,
                ),
              ),
              CustomListTile(
                title: 'profile.subject'.tr(),
                subtitle: ticket.ticketSubject ?? 'profile.no_subject'.tr(),
                leading: Icon(
                  Icons.subject,
                  color: context.colorScheme.onSurface,
                ),
              ),
              CustomListTile(
                title: 'profile.created_at'.tr(),
                subtitle: formatDate(ticket.createdAt),
                leading: Icon(
                  Icons.calendar_today,
                  color: context.colorScheme.onSurface,
                ),
              ),

              const Divider(),

              Text(
                'profile.message'.tr(),
                style: context.textTheme.titleMedium?.copyWith(
                  color: context.colorScheme.onSurface,
                ),
              ),

              8.h.boxH,

              Container(
                width: double.infinity,
                padding: context.all(12.w),
                decoration: BoxDecoration(
                  color: context.containerColors.primary, // subtle background
                  borderRadius: BorderRadius.circular(8.r),
                  border: Border.all(color: context.colorScheme.outline),
                ),
                child: Text(
                  ticket.message ?? 'profile.no_message'.tr(),
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: context.colorScheme.onSurface,
                  ),
                ),
              ),

              24.h.boxH,
              AppTextButton(
                buttonText: 'profile.close'.tr(),
                borderColor: context.colorScheme.primary,
                onPressed: () => context.pop(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
