import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:courier_app/features/profile/data/repos/profile_repo.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/constants/app_collections.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/data_source/local/shared.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/errors/firebase_failuer.dart';
import '../../../auth/data/models/user_model.dart';
import '../models/update_profile_params.dart';
import '../models/update_vehicle_params.dart';

class ProfileRepoImpl implements ProfileRepo {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  @override
  Future<Either<Failure, UserModel>> getUserProfile({
    required String userId,
  }) async {
    try {
      final userDoc =
          await _firestore.collection(AppCollections.courier).doc(userId).get();

      if (!userDoc.exists) {
        return Left(
          FirebaseFailure(code: 'USER_NOT_FOUND', message: 'User not found'),
        );
      }

      final user = UserModel.fromFireStore(userDoc.data()!);
      await updateCachedUser(user: user);
      return Right(user);
    } catch (e, stack) {
      return Left(FirebaseFailure.from(e, stack));
    }
  }

  @override
  Future<Either<Failure, void>> updateProfile({
    required UpdateProfileParams params,
  }) async {
    try {
      final updateData = params.toMap();

      if (updateData.isEmpty) {
        return const Right(null);
      }

      await _firestore
          .collection(AppCollections.courier)
          .doc(params.userId)
          .update(updateData);

      // Update cached user
      final cachedUser = getCachedUser();
      if (cachedUser != null) {
        final updatedUser = UserModel(
          userId: cachedUser.userId,
          fcmToken: cachedUser.fcmToken,
          username: params.username ?? cachedUser.username,
          email: params.email ?? cachedUser.email,
          phone: params.phone ?? cachedUser.phone,
          createdAt: cachedUser.createdAt,
          imageUrl: params.imageUrl ?? cachedUser.imageUrl,
          role: cachedUser.role,
          nationalID: cachedUser.nationalID,
          nationalIDImageUrl: cachedUser.nationalIDImageUrl,
          vehicleType: cachedUser.vehicleType,
          isVerified: cachedUser.isVerified,
          vehicleNumber: cachedUser.vehicleNumber,
          licenseNumber: cachedUser.licenseNumber,
          licenseImageUrl: cachedUser.licenseImageUrl,
          status: cachedUser.status,
          rating: cachedUser.rating,
          totalDeliveries: cachedUser.totalDeliveries,
          totalEarnings: cachedUser.totalEarnings,
        );
        await updateCachedUser(user: updatedUser);
      }

      return const Right(null);
    } catch (e, stack) {
      return Left(FirebaseFailure.from(e, stack));
    }
  }

  @override
  Future<Either<Failure, void>> updateVehicle({
    required UpdateVehicleParams params,
  }) async {
    try {
      final updateData = params.toMap();

      if (updateData.isEmpty) {
        return const Right(null);
      }

      await _firestore
          .collection(AppCollections.courier)
          .doc(params.userId)
          .update(updateData);

      // Update cached user
      final cachedUser = getCachedUser();
      if (cachedUser != null) {
        final updatedUser = UserModel(
          userId: cachedUser.userId,
          fcmToken: cachedUser.fcmToken,
          username: cachedUser.username,
          email: cachedUser.email,
          phone: cachedUser.phone,
          createdAt: cachedUser.createdAt,
          imageUrl: cachedUser.imageUrl,
          role: cachedUser.role,
          nationalID: cachedUser.nationalID,
          nationalIDImageUrl: cachedUser.nationalIDImageUrl,
          vehicleType: params.vehicleType ?? cachedUser.vehicleType,
          isVerified: cachedUser.isVerified,
          vehicleNumber: params.vehicleNumber ?? cachedUser.vehicleNumber,
          licenseNumber: params.licenseNumber ?? cachedUser.licenseNumber,
          licenseImageUrl: params.licenseImageUrl ?? cachedUser.licenseImageUrl,
          status: cachedUser.status,
          rating: cachedUser.rating,
          totalDeliveries: cachedUser.totalDeliveries,
          totalEarnings: cachedUser.totalEarnings,
        );
        await updateCachedUser(user: updatedUser);
      }

      return const Right(null);
    } catch (e, stack) {
      return Left(FirebaseFailure.from(e, stack));
    }
  }

  @override
  UserModel? getCachedUser() {
    final userData = CacheStorage.read(AppConstants.userKey, isDecoded: true);
    if (userData == null) return null;
    return UserModel.fromFireStore(userData);
  }

  @override
  Future<void> updateCachedUser({required UserModel user}) async {
    final userData = user.toFireStore();
    final encodedData = jsonEncode(userData);
    await CacheStorage.write(AppConstants.userKey, encodedData);
  }
}
