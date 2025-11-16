part of 'get_all_packages_cubit.dart';

sealed class GetAllPackagesState {}

class GetAllPackagesInitial extends GetAllPackagesState {}

class GetAllPackagesLoading extends GetAllPackagesState {}

class GetAllPackagesSuccess extends GetAllPackagesState {
  final List<PackageEntity> packages;
  GetAllPackagesSuccess(this.packages);
}

class GetAllPackagesError extends GetAllPackagesState {
  final String message;
  GetAllPackagesError(this.message);
}
