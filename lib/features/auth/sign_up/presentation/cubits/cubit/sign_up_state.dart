part of 'sign_up_cubit.dart';

class SignUpState extends Equatable {
  final StateStatus status;
  final int currentPage;

  final VehicleType vehicleType;

  const SignUpState({required this.status, required this.currentPage,required this.vehicleType});
  factory SignUpState.initial() =>
      SignUpState(status: StateStatus.initial, currentPage: 0, vehicleType: VehicleType.car);

  SignUpState copyWith({StateStatus? status, int? currentPage, VehicleType? vehicleType}) {
    return SignUpState(
      status: status ?? this.status,
      currentPage: currentPage ?? this.currentPage,
      vehicleType: vehicleType ?? this.vehicleType,
    );
  }

  @override
  List<Object?> get props => [status, currentPage, vehicleType];
}
