part of 'get_package_by_id_cubit.dart';

sealed class GetPackageByIdState {}

class GetPackageByIdInitial extends GetPackageByIdState {}

class GetPackageByIdLoading extends GetPackageByIdState {}

class GetPackageByIdSuccess extends GetPackageByIdState {
  final PackageEntity package;
  GetPackageByIdSuccess(this.package);
}

class GetPackageByIdFailure extends GetPackageByIdState {
  final String message;
  GetPackageByIdFailure(this.message);
}
