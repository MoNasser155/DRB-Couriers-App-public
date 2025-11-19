import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';

import '../../../../../../core/di/services_locator.dart';
import '../../../../../../core/widgets/custom_snakbar.dart';
import '../../../../../../core/routing/routes.dart';
import '../../../../../../core/helpers/base_extensions/context/navigation.dart';
import '../../../../../../core/widgets/custom_dialog.dart';
import '../../../../../auth/data/repos/auth_repo.dart';

part 'settings_state.dart';

class SettingsCubit extends Cubit<SettingsState> {
  SettingsCubit() : super(SettingsInitial());

  static SettingsCubit get(BuildContext context) => BlocProvider.of(context);

  final _authRepo = sl<AuthRepo>();

  Future<void> deleteAccount(BuildContext context) async {
    final confirmed = await _showDeleteConfirmationDialog(context);
    if (confirmed != true) return;

    emit(SettingsDeletingAccount());

    final result = await _authRepo.deleteAccount();

    result.fold(
      (failure) {
        emit(SettingsError(message: failure.message));
        if (context.mounted) {
          showErrorSnackBar(context, failure.message);
        }
      },
      (_) {
        emit(SettingsAccountDeleted(message: 'Account deleted successfully'));
        if (context.mounted) {
          showSuccessSnackBar(context, 'Account deleted successfully');
          context.pushNamedAndRemoveUntil(
            Routes.loginScreen,
            predicate: (_) => false,
          );
        }
      },
    );
  }

  Future<bool?> _showDeleteConfirmationDialog(BuildContext context) async {
    return CustomDialog.show(
      context: context,
      title: 'Delete Account',
      message:
          'Are you sure you want to delete your account? This action cannot be undone and all your data will be permanently deleted.',
      confirmText: 'Delete',
      cancelText: 'Cancel',
      isDanger: true,
      icon: Icons.delete_forever_rounded,
    );
  }
}
