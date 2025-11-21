import 'package:courier_app/features/packages_screen/data/repos/package_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'delete_package_state.dart';

class DeletePackageCubit extends Cubit<DeletePackageState> {
  final PackageRepo packageRepo;

  DeletePackageCubit(this.packageRepo) : super(DeletePackageInitial());

  Future<void> deletePackage(String packageId) async {
    emit(DeletePackageLoading());

    final result = await packageRepo.deletePackage(packageId);

    result.fold(
      ifLeft: (failure) {
        emit(DeletePackageFailure(message: failure.message));
      },
      ifRight: (success) {
        emit(DeletePackageSuccess(message: "Package deleted successfully"));
      },
    );
  }
}
