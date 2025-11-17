import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import '../../../../../../core/di/services_locator.dart';
import '../../../../../../core/enums/vehicle_type.dart';
import '../../../../../../core/widgets/custom_snakbar.dart';
import '../../../../../auth/data/models/user_model.dart';
import '../../../../data/repos/profile_repo.dart';
import '../../../../data/models/update_vehicle_params.dart';

part 'vehicle_state.dart';

class VehicleCubit extends Cubit<VehicleState> {
  VehicleCubit() : super(VehicleInitial());

  static VehicleCubit get(context) => BlocProvider.of(context);

  final _profileRepo = sl<ProfileRepo>();

  final TextEditingController vehicleNumberController = TextEditingController();
  final TextEditingController licenseNumberController = TextEditingController();

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  VehicleType _selectedVehicleType = VehicleType.car;
  VehicleType get selectedVehicleType => _selectedVehicleType;

  String? _selectedLicenseImagePath;
  String? get selectedLicenseImagePath => _selectedLicenseImagePath;

  UserModel? _currentUser;
  UserModel? get currentUser => _currentUser;

  void setVehicleType(VehicleType type) {
    _selectedVehicleType = type;
    emit(VehicleTypeChanged(type: type));
  }

  void setLicenseImagePath(String? path) {
    _selectedLicenseImagePath = path;
  }

  Future<void> loadVehicleInfo() async {
    emit(VehicleLoading());

    final cachedUser = _profileRepo.getCachedUser();
    if (cachedUser != null) {
      _currentUser = cachedUser;
      _fillControllers(cachedUser);
      emit(VehicleLoaded(user: cachedUser));
    }

    // Fetch from server
    if (cachedUser != null) {
      final result = await _profileRepo.getUserProfile(
        userId: cachedUser.userId!,
      );
      result.fold(
        (failure) {
          // Keep showing cached data if server fetch fails
          if (_currentUser != null) {
            emit(VehicleLoaded(user: _currentUser!));
          } else {
            emit(VehicleError(message: failure.message));
          }
        },
        (user) {
          _currentUser = user;
          _fillControllers(user);
          emit(VehicleLoaded(user: user));
        },
      );
    } else {
      emit(VehicleError(message: 'No user data found'));
    }
  }

  void _fillControllers(UserModel user) {
    vehicleNumberController.text = user.vehicleNumber ?? '';
    licenseNumberController.text = user.licenseNumber ?? '';
    _selectedVehicleType = user.vehicleType ?? VehicleType.car;
  }

  Future<void> updateVehicleInfo(BuildContext context) async {
    if (!formKey.currentState!.validate()) return;

    emit(VehicleUpdating());

    final user = _profileRepo.getCachedUser();
    if (user == null) {
      showErrorSnackBar(context, 'User not found');
      emit(VehicleError(message: 'User not found'));
      return;
    }

    final params = UpdateVehicleParams(
      userId: user.userId!,
      vehicleType: _selectedVehicleType,
      vehicleNumber: vehicleNumberController.text,
      licenseNumber: licenseNumberController.text,
      licenseImageUrl: _selectedLicenseImagePath ?? user.licenseImageUrl,
    );

    final result = await _profileRepo.updateVehicle(params: params);

    result.fold(
      (failure) {
        showErrorSnackBar(context, failure.message);
        emit(VehicleError(message: failure.message));
      },
      (_) async {
        // Reload vehicle info to get the updated information
        final refreshResult = await _profileRepo.getUserProfile(
          userId: user.userId!,
        );

        refreshResult.fold(
          (failure) {
            showErrorSnackBar(context, 'Updated but failed to refresh');
            emit(VehicleError(message: failure.message));
          },
          (updatedUser) {
            _currentUser = updatedUser;
            _fillControllers(updatedUser);

            if (context.mounted) {
              showSuccessSnackBar(
                context,
                'Vehicle information updated successfully',
              );
              emit(
                VehicleUpdateSuccess(
                  message: 'Vehicle information updated successfully',
                  user: updatedUser,
                ),
              );
              Navigator.pop(context, true);
            }
          },
        );
      },
    );
  }

  @override
  Future<void> close() {
    vehicleNumberController.dispose();
    licenseNumberController.dispose();
    return super.close();
  }
}
