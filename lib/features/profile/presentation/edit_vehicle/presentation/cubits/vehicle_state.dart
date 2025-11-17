part of 'vehicle_cubit.dart';

abstract class VehicleState {}

class VehicleTypeChanged extends VehicleState {
  final VehicleType type;

  VehicleTypeChanged({required this.type});
}

class VehicleInitial extends VehicleState {}

class VehicleLoading extends VehicleState {}

class VehicleLoaded extends VehicleState {
  final UserModel user;

  VehicleLoaded({required this.user});
}

class VehicleUpdating extends VehicleState {}

class VehicleUpdateSuccess extends VehicleState {
  final String message;
  final UserModel user;

  VehicleUpdateSuccess({required this.message, required this.user});
}

class VehicleError extends VehicleState {
  final String message;

  VehicleError({required this.message});
}
