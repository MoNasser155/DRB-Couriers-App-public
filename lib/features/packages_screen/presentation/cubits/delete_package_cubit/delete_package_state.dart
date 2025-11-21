part of 'delete_package_cubit.dart';

sealed class DeletePackageState {}

class DeletePackageInitial extends DeletePackageState {}

class DeletePackageLoading extends DeletePackageState {}

class DeletePackageSuccess extends DeletePackageState {
  final String message;
  DeletePackageSuccess({required this.message});
}

class DeletePackageFailure extends DeletePackageState {
  final String message;
  DeletePackageFailure({required this.message});
}
