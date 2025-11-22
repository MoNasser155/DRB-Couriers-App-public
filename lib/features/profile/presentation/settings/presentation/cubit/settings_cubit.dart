import 'package:easy_localization/easy_localization.dart';
import 'package:easy_localization/easy_localization.dart';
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
        emit(
          SettingsAccountDeleted(
            message: 'profile.account_deleted_successfully'.tr(),
          ),
        );
        if (context.mounted) {
          showSuccessSnackBar(
            context,
            'profile.account_deleted_successfully'.tr(),
          );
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
      title: 'profile.delete_account_title'.tr(),
      message: 'profile.delete_account_message'.tr(),
      confirmText: 'profile.delete_button'.tr(),
      cancelText: 'profile.cancel'.tr(),
      isDanger: true,
      icon: Icons.delete_forever_rounded,
    );
  }
}
