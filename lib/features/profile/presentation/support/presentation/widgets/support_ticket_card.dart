import 'package:courier_app/features/profile/presentation/support/presentation/widgets/ticket_detail_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

import '../../../../../../core/helpers/base_extensions/context/padding.dart';
import '../../../../../../core/helpers/base_extensions/context/theme_extensions.dart';
import '../../../../../../core/theming/app_text_styles.dart';
import '../../../../../../core/widgets/custom_list_tile.dart';
import '../../../../data/models/support_ticket_model.dart';

class SupportTicketCard extends StatelessWidget {
  final SupportTicketModel ticket;

  const SupportTicketCard({super.key, required this.ticket});

  @override
  Widget build(BuildContext context) {
    final isResolved = ticket.isResolved ?? false;
    final statusColor = isResolved ? Colors.green : Colors.orange;

    // Subtitle
    final message = ticket.message ?? 'No message';
    final truncatedMessage =
        message.length > 60 ? '${message.substring(0, 60)}...' : message;

    final date = _formatDate(ticket.createdAt);
    final ticketId = '#${ticket.ticketId?.substring(0, 8) ?? 'N/A'}';
    final subtitle = '$truncatedMessage\n$date • $ticketId';

    return Container(
      margin: context.only(bottom: 8.h),
      child: CustomListTile(
        onTap:
            () => showDialog(
              context: context,
              builder: (_) => TicketDetailDialog(ticket: ticket),
            ),
        backgroundColor: context.containerColors.card,
        showBorder: true,
        borderColor: context.colorScheme.onSurface.withValues(alpha: 0.12),
        borderRadius: 12.0,
        padding: context.symmetric(horizontal: 16.w, vertical: 12.h),
        showArrow: false,

        leading: Container(
          width: 48.w,
          height: 48.h,
          decoration: BoxDecoration(
            color: statusColor.shade900.withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Icon(
            isResolved ? Icons.check_circle : Icons.pending,
            color: statusColor.shade400,
            size: 24.sp,
          ),
        ),

        title: ticket.ticketSubject ?? 'No Subject',
        titleStyle: context.textTheme.titleMedium!.copyWith(
          color: context.colorScheme.onSurface,
        ),

        subtitle: subtitle,
        subtitleStyle: context.textTheme.bodyMedium!.copyWith(
          color: context.colorScheme.secondaryFixed,
        ),

        trailing: Container(
          padding: context.symmetric(horizontal: 10.w, vertical: 4.h),
          decoration: BoxDecoration(
            color: statusColor.shade900.withValues(alpha: 0.5),
            borderRadius: BorderRadius.circular(8.r),
            border: Border.all(color: statusColor.shade700),
          ),
          child: Text(
            isResolved ? 'Resolved' : 'Pending',
            style: AppTextStyles.avenir10Regular.copyWith(
              color: statusColor.shade400,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }

  String _formatDate(String? dateString) {
    if (dateString == null) return 'N/A';
    try {
      return DateFormat('MMM dd, yyyy').format(DateTime.parse(dateString));
    } catch (_) {
      return 'N/A';
    }
  }
}
