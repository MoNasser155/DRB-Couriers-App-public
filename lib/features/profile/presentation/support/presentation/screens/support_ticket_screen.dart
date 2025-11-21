import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../core/di/services_locator.dart';
import '../../../../../../core/theming/app_colors.dart';
import '../../../../../../core/widgets/custom_appbar.dart';
import '../../../../../../core/helpers/base_extensions/context/theme_extensions.dart';
import '../cubit/support_cubit.dart';
import '../widgets/create_ticket_dialog.dart';
import '../widgets/support_ticket_body.dart';

class SupportScreen extends StatelessWidget {
  const SupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<SupportCubit>()..loadUserTickets(),
      child: Builder(
        builder: (BuildContext context) {
          return Scaffold(
            appBar: CustomAppBar(
              title: 'profile.support_tickets'.tr(),
              showBackButton: true,
            ),
            body: const SupportTicketBody(),
            floatingActionButton: FloatingActionButton.extended(
              onPressed: () {
                showDialog(
                  context: context,
                  builder:
                      (_) => BlocProvider.value(
                        value: context.read<SupportCubit>(),
                        child: const CreateTicketDialog(),
                      ),
                );
              },
              backgroundColor: AppColors.primaryColor,
              icon: const Icon(Icons.add, color: Colors.white),
              label: Text(
                'profile.new_ticket'.tr(),
                style: context.textTheme.titleSmall?.copyWith(
                  color: context.colorScheme.onPrimary,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
