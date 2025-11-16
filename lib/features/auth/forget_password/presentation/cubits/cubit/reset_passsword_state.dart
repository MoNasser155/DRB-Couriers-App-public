part of 'reset_passsword_cubit.dart';

class ResetPassswordState extends Equatable {
  final StateStatus status;
  final int timerSeconds;
  const ResetPassswordState({required this.status, required this.timerSeconds});

  factory ResetPassswordState.initial() {
    return const ResetPassswordState(
      status: StateStatus.initial,
      timerSeconds: 59,
    );
  }

  ResetPassswordState copyWith({StateStatus? status, int? timerSeconds}) {
    return ResetPassswordState(
      status: status ?? this.status,
      timerSeconds: timerSeconds ?? this.timerSeconds,
    );
  }

  @override
  List<Object?> get props => [ status, timerSeconds ];
}
