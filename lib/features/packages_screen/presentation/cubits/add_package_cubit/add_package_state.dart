part of 'add_package_cubit.dart';

sealed class AddPackageState {}

class AddPackageInitial extends AddPackageState {}

class AddPackageLoading extends AddPackageState {}

class AddPackageSuccess extends AddPackageState {
  final PackageEntity packageEntity;

  AddPackageSuccess({required this.packageEntity});
}

class AddPackageError extends AddPackageState {
  final String message;

  AddPackageError({required this.message});
}
