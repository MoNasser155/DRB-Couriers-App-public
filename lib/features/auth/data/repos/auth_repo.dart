import 'package:cloud_firestore/cloud_firestore.dart';
import 'dart:convert';
import 'package:courier_app/core/errors/failures.dart';
import 'package:courier_app/core/errors/firebase_failuer.dart';
import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../../core/constants/app_collections.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/data_source/local/shared.dart';
import '../../../../core/enums/courier_status.dart';
import '../models/login_params.dart';
import '../models/sign_up_params.dart';
import '../models/user_model.dart';

abstract class AuthRepo {
  Future<Either<Failure, User>> signUp({required SignUpParams params});
  Future<Either<Failure, UserModel>> signIn({required LoginParams params});
  Future<Either<Failure, void>> addUser({required UserModel userModel});
  Future<Either<Failure, UserModel>> getUserData({required String userId});
  Future<void> saveUserData({required UserModel userModel});
  Future<Either<Failure, void>> sendPasswordResetEmail({required String email});
  UserModel? getCurrentUser();
  User? getCurrentFirebaseUser();
  Future<Either<Failure, void>> logout();
  Future<Either<Failure, void>> deleteAccount();
  Future<Either<Failure, void>> changePassword({
    required String currentPassword,
    required String newPassword,
  });
}

class AuthRepoImpl implements AuthRepo {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  @override
  Future<Either<Failure, User>> signUp({required SignUpParams params}) async {
    try {
      final credential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: params.email,
        password: params.password,
      );
      // send email verification
      await credential.user!.sendEmailVerification();

      // save user data to firestore
      final userModel = UserModel(
        userId: credential.user!.uid,
        email: params.email,
        username: params.username,
        phone: params.phone,
        imageUrl: params.imageUrl,
        role: params.role,
        nationalID: params.nationalID,
        nationalIDImageUrl: params.nationalIDImageUrl,
        vehicleType: params.vehicleType,
        vehicleNumber: params.vehicleNumber,
        licenseNumber: params.licenseNumber,
        licenseImageUrl: params.licenseImageUrl,
        createdAt: DateTime.now().toUtc().toString(),
        fcmToken: 'fcmToken',
        isVerified: false,
        status: CourierStatus.available,
        rating: 0.0,
        totalDeliveries: 0,
        totalEarnings: 0,
      );
      final addUserResult = await addUser(userModel: userModel);

      return addUserResult.fold(
        (failure) {
          return Left(failure);
        },
        (_) async {
          // Save user data to cache after successful signup
          await saveUserData(userModel: userModel);
          return Right(credential.user!);
        },
      );
    } catch (e, stack) {
      return Left(FirebaseFailure.from(e, stack));
    }
  }

  @override
  Future<Either<Failure, void>> addUser({required UserModel userModel}) async {
    try {
      await _firestore
          .collection(AppCollections.courier)
          .doc(userModel.userId)
          .set(userModel.toFireStore());
      return const Right(null);
    } catch (e, stack) {
      return Left(FirebaseFailure.from(e, stack));
    }
  }

  @override
  Future<Either<Failure, UserModel>> getUserData({
    required String userId,
  }) async {
    try {
      final user =
          await _firestore.collection(AppCollections.courier).doc(userId).get();
      return Right(UserModel.fromFireStore(user.data()!));
    } catch (e, stack) {
      return Left(FirebaseFailure.from(e, stack));
    }
  }

  @override
  Future<Either<Failure, UserModel>> signIn({
    required LoginParams params,
  }) async {
    try {
      final credential = await _firebaseAuth.signInWithEmailAndPassword(
        email: params.email,
        password: params.password,
      );

      final userResult = await getUserData(userId: credential.user!.uid);
      return userResult.fold((failure) => Left(failure), (user) async {
        await saveUserData(userModel: user);
        return Right(user);
      });
    } catch (e, stack) {
      return Left(FirebaseFailure.from(e, stack));
    }
  }

  @override
  Future<void> saveUserData({required UserModel userModel}) async {
    final userData = userModel.toFireStore();
    final encodedData = jsonEncode(userData);
    await CacheStorage.write(AppConstants.userKey, encodedData);
  }

  @override
  Future<Either<Failure, void>> sendPasswordResetEmail({
    required String email,
  }) async {
    try {
      await _firebaseAuth.sendPasswordResetEmail(email: email);
      return const Right(null);
    } catch (e, stack) {
      return Left(FirebaseFailure.from(e, stack));
    }
  }

  @override
  UserModel? getCurrentUser() {
    final userData = CacheStorage.read(AppConstants.userKey, isDecoded: true);
    if (userData == null) return null;
    return UserModel.fromFireStore(userData);
  }

  @override
  User? getCurrentFirebaseUser() {
    return _firebaseAuth.currentUser;
  }

  @override
  Future<Either<Failure, void>> logout() async {
    try {
      await _firebaseAuth.signOut();
      await CacheStorage.deleteAll();
      return const Right(null);
    } catch (e, stack) {
      return Left(FirebaseFailure.from(e, stack));
    }
  }

  @override
  Future<Either<Failure, void>> deleteAccount() async {
    try {
      final currentUser = _firebaseAuth.currentUser;
      if (currentUser == null) {
        return Left(
          FirebaseFailure(
            code: 'NO_USER',
            message: 'No user is currently signed in',
          ),
        );
      }

      final userId = currentUser.uid;

      await _firestore.collection(AppCollections.courier).doc(userId).delete();
      await currentUser.delete();
      await CacheStorage.deleteAll();

      return const Right(null);
    } catch (e, stack) {
      return Left(FirebaseFailure.from(e, stack));
    }
  }

  @override
  Future<Either<Failure, void>> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    try {
      final currentUser = _firebaseAuth.currentUser;
      if (currentUser == null) {
        return Left(
          FirebaseFailure(
            code: 'NO_USER',
            message: 'No user is currently signed in',
          ),
        );
      }
      final email = currentUser.email;
      if (email == null) {
        return Left(
          FirebaseFailure(code: 'NO_EMAIL', message: 'User email not found'),
        );
      }
      final credential = EmailAuthProvider.credential(
        email: email,
        password: currentPassword,
      );

      await currentUser.reauthenticateWithCredential(credential);
      await currentUser.updatePassword(newPassword);

      return const Right(null);
    } catch (e, stack) {
      return Left(FirebaseFailure.from(e, stack));
    }
  }
}
