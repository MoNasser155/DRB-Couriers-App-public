part of 'sign_up_cubit.dart';

class SignUpState extends Equatable {
  final StateStatus status;
  final int currentPage;

  const SignUpState({required this.status, required this.currentPage});
  factory SignUpState.initial() =>
      SignUpState(status: StateStatus.initial, currentPage: 0);

  SignUpState copyWith({StateStatus? status, int? currentPage}) {
    return SignUpState(
      status: status ?? this.status,
      currentPage: currentPage ?? this.currentPage,
    );
  }

  @override
  List<Object> get props => [status, currentPage];
}
