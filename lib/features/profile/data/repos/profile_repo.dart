import 'package:courier_app/core/errors/failures.dart';
import 'package:courier_app/features/auth/data/models/user_model.dart';
import 'package:dartz/dartz.dart';
import '../models/update_profile_params.dart';
import '../models/update_vehicle_params.dart';

abstract class ProfileRepo {
  Future<Either<Failure, UserModel>> getUserProfile({required String userId});
  Future<Either<Failure, void>> updateProfile({
    required UpdateProfileParams params,
  });
  Future<Either<Failure, void>> updateVehicle({
    required UpdateVehicleParams params,
  });
  UserModel? getCachedUser();
  Future<void> updateCachedUser({required UserModel user});
}
