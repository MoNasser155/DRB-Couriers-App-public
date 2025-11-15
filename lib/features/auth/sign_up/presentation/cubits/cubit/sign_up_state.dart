part of 'sign_up_cubit.dart';

class SignUpState extends Equatable {
  final StateStatus status;
  final int currentPage;

  final VehicleType? vehicleType;
  final bool isAcceptTerms;

  const SignUpState({
    required this.status,
    required this.currentPage,
    this.vehicleType,
    required this.isAcceptTerms,
  });
  factory SignUpState.initial() => SignUpState(
    status: StateStatus.initial,
    currentPage: 0,
    vehicleType: null,
    isAcceptTerms: false,
  );

  SignUpState copyWith({
    StateStatus? status,
    int? currentPage,
    VehicleType? vehicleType,
    bool? isAcceptTerms,
  }) {
    return SignUpState(
      status: status ?? this.status,
      currentPage: currentPage ?? this.currentPage,
      vehicleType: vehicleType ?? this.vehicleType,
      isAcceptTerms: isAcceptTerms ?? this.isAcceptTerms,
    );
  }

  @override
  List<Object?> get props => [status, currentPage, vehicleType, isAcceptTerms];
}
