import 'package:courier_app/core/helpers/base_extensions/context/navigation.dart';
import 'package:courier_app/core/widgets/custom_snakbar.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../../core/di/services_locator.dart';
import '../../../../../../core/enums/state_status.dart';
import '../../../../../../core/routing/routes.dart';
import '../../../../data/models/login_params.dart';
import '../../../../data/repos/auth_repo.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginState.initial());

  static LoginCubit get(context) => BlocProvider.of(context);

  final _authRepo = sl<AuthRepo>();

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  Future<void> login(BuildContext context) async {
    if (!formKey.currentState!.validate()) return;
    emit(state.copyWith(status: StateStatus.loading));
    final result = await _authRepo.signIn(
      params: LoginParams(
        email: emailController.text,
        password: passwordController.text,
      ),
    );
    result.fold(
      (failure) {
        showErrorSnackBar(context, failure.message);
        emit(state.copyWith(status: StateStatus.failure));
      },
      (user) {
        context.pushNamedAndRemoveUntil(
          Routes.mainView,
          predicate: (_) => false,
        );
        emit(state.copyWith(status: StateStatus.success));
      },
    );
  }
}
