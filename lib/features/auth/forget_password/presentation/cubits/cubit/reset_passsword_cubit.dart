import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../../core/di/services_locator.dart';
import '../../../../../../core/enums/state_status.dart';
import '../../../../data/repos/auth_repo.dart';
import '../../widgets/reset_password_popup.dart';

part 'reset_passsword_state.dart';

class ResetPassswordCubit extends Cubit<ResetPassswordState> {
  ResetPassswordCubit() : super(ResetPassswordState.initial());

  static ResetPassswordCubit get(context) =>
      BlocProvider.of<ResetPassswordCubit>(context);

  final _authRepo = sl<AuthRepo>();

  final TextEditingController emailController = TextEditingController();

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  void timer() async {
    if (state.timerSeconds != 0) {
      for (int i = state.timerSeconds; i > 0; i--) {
        await Future.delayed(const Duration(seconds: 1), () {
          emit(state.copyWith(timerSeconds: i - 1));
        });
      }
    }
  }

  Future<void> sendResetPasswordEmail(BuildContext context) async {
    if (!formKey.currentState!.validate()) return;
    emit(state.copyWith(status: StateStatus.loading));
    final result = await _authRepo.sendPasswordResetEmail(
      email: emailController.text,
    );
    result.fold(
      (failure) {
        emit(state.copyWith(status: StateStatus.failure));
      },
      (r) {
        ResetPasswordPopup.show(
          context: context,
          title: 'Email Sent Successfully',
          subTitle: 'Check your email to reset your password',
        );
        emit(state.copyWith(status: StateStatus.success));
      },
    );
  }
}
