import 'package:courier_app/features/packages_screen/data/entities/package_entity.dart';
import 'package:courier_app/features/packages_screen/data/repos/package_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'get_package_by_id_state.dart';

class GetPackageByIdCubit extends Cubit<GetPackageByIdState> {
  final PackageRepo packageRepo;

  GetPackageByIdCubit(this.packageRepo) : super(GetPackageByIdInitial());

  Future<void> getPackageByTrackingId(String trackingId) async {
    emit(GetPackageByIdLoading());
    final result = await packageRepo.getPackageByTrackingId(trackingId);
    result.fold(
      ifLeft: (failure) {
        emit(GetPackageByIdFailure(failure.message));
      },
      ifRight: (package) {
        emit(GetPackageByIdSuccess(package));
      },

      // (failure) => emit(GetPackageByIdFailure(failure.message)),
      // (package) => emit(GetPackageByIdSuccess(package)),
    );
  }
}
