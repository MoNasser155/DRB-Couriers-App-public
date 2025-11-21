import 'package:courier_app/features/packages_screen/data/entities/package_entity.dart';
import 'package:courier_app/features/packages_screen/data/repos/package_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'get_all_packages_state.dart';

class GetAllPackagesCubit extends Cubit<GetAllPackagesState> {
  final PackageRepo packageRepo;
  GetAllPackagesCubit(this.packageRepo) : super(GetAllPackagesInitial());

  Future<void> getAllPackages({String? courierId}) async {
    emit(GetAllPackagesLoading());
    final result = await packageRepo.getAllPackages(courierId);

    result.fold(
      ifLeft: (failure) {
        emit(GetAllPackagesError(failure.message));
      },
      ifRight: (packages) {
        emit(GetAllPackagesSuccess(packages));
      },
    );
  }
}
