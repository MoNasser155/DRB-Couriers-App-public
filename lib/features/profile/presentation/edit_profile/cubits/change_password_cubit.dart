import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';

import '../../../../../core/di/services_locator.dart';
import '../../../../../core/widgets/custom_snakbar.dart';
import '../../../../auth/data/repos/auth_repo.dart';

part 'change_password_state.dart';

class ChangePasswordCubit extends Cubit<ChangePasswordState> {
  ChangePasswordCubit() : super(ChangePasswordInitial());

  static ChangePasswordCubit get(BuildContext context) =>
      BlocProvider.of(context);

  final _authRepo = sl<AuthRepo>();

  final currentPasswordController = TextEditingController();
  final newPasswordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final passwordFormKey = GlobalKey<FormState>();

  Future<void> changePassword(BuildContext context) async {
    if (!passwordFormKey.currentState!.validate()) return;

    emit(ChangePasswordLoading());

    final result = await _authRepo.changePassword(
      currentPassword: currentPasswordController.text,
      newPassword: newPasswordController.text,
    );

    result.fold(
      (failure) {
        emit(ChangePasswordError(message: failure.message));
        if (context.mounted) {
          showErrorSnackBar(context, failure.message);
        }
      },
      (_) {
        currentPasswordController.clear();
        newPasswordController.clear();
        confirmPasswordController.clear();

        emit(ChangePasswordSuccess(message: 'Password changed successfully'));

        if (context.mounted) {
          showSuccessSnackBar(context, 'Password changed successfully');
          Navigator.pop(context, true);
        }
      },
    );
  }

  @override
  Future<void> close() {
    currentPasswordController.dispose();
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    return super.close();
  }
}
