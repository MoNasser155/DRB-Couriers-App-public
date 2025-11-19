import 'package:courier_app/core/helpers/base_extensions/context/navigation.dart';
import 'package:courier_app/core/widgets/app_text_button.dart';
import 'package:courier_app/core/widgets/custom_list_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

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
      if (dateString == null) return 'N/A';
      try {
        return DateFormat(
          'MMM dd, yyyy HH:mm',
        ).format(DateTime.parse(dateString));
      } catch (_) {
        return 'N/A';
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
                    'Ticket Details',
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
                          isResolved ? 'Resolved' : 'Pending',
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
                title: 'Ticket ID',
                subtitle: ticket.ticketId ?? 'N/A',
                leading: Icon(
                  Icons.confirmation_number,
                  color: context.colorScheme.onSurface,
                ),
              ),
              CustomListTile(
                title: 'Subject',
                subtitle: ticket.ticketSubject ?? 'No Subject',
                leading: Icon(
                  Icons.subject,
                  color: context.colorScheme.onSurface,
                ),
              ),
              CustomListTile(
                title: 'Created At',
                subtitle: formatDate(ticket.createdAt),
                leading: Icon(
                  Icons.calendar_today,
                  color: context.colorScheme.onSurface,
                ),
              ),

              const Divider(),

              Text(
                'Message',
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
                  ticket.message ?? 'No message',
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: context.colorScheme.onSurface,
                  ),
                ),
              ),

              24.h.boxH,
              AppTextButton(
                buttonText: 'close',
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
