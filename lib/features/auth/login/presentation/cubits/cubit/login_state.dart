part of 'login_cubit.dart';

class LoginState extends Equatable {
  final StateStatus status;
  const LoginState({required this.status});

  factory LoginState.initial() => const LoginState(status: StateStatus.initial);

  LoginState copyWith({StateStatus? status}) {
    return LoginState(status: status ?? this.status);
  }

  @override
  List<Object?> get props => [status];
}
