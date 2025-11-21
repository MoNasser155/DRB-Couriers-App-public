import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:courier_app/features/packages_screen/data/entities/package_entity.dart';
import 'package:courier_app/features/packages_screen/data/models/package_model.dart';
import 'package:courier_app/features/packages_screen/data/repos/package_repo.dart';
import 'package:courier_app/features/packages_screen/presentation/failures.dart';
import 'package:dart_either/dart_either.dart';

class PackageRepoImpl implements PackageRepo {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  @override
  Future<Either<Failures, void>> addPackage(PackageEntity package) async {
    try {
      final model = PackageModel(
        packageId: package.packageId,
        userId: package.userId,
        courierId: package.courierId,
        deliveryType: package.deliveryType,
        status: package.status,
        pickupLocation: package.pickupLocation,
        dropOffLocation: package.dropOffLocation,
        isFragile: package.isFragile,
        size: package.size,
        weight: package.weight,
        packageContent: package.packageContent,
        paymentMethod: package.paymentMethod,
        paymentId: package.paymentId,
        paymentStatus: package.paymentStatus,
        price: package.price,
        notes: package.notes,
        createdAt: package.createdAt,
        deliveredAt: package.deliveredAt,
        recipientInfo: package.recipientInfo,
        reviewId: package.reviewId,
      );

      final docRef = firestore.collection("packages").doc(model.packageId);

      await docRef.set(model.toMap());
      return Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failures, PackageEntity>> getPackageByTrackingId(
    String trackingId,
  ) async {
    try {
      final snapshot =
          await firestore
              .collection('packages')
              .where('package_id', isEqualTo: trackingId)
              .limit(1)
              .get();

      if (snapshot.docs.isNotEmpty) {
        final package = PackageModel.fromMap(snapshot.docs.first.data());
        return Right(package);
      } else {
        return Left(
          ServerFailure('No package found for tracking ID: $trackingId'),
        );
      }
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failures, List<PackageEntity>>> getAllPackages(
    String? courirId,
  ) async {
    try {
      Query<Map<String, dynamic>> query = firestore.collection("packages");

      // Filter by courier ID if provided
      if (courirId != null && courirId.isNotEmpty) {
        query = query.where('courier_id', isEqualTo: courirId);
      }

      final snapshot = await query.get();

      final packages =
          snapshot.docs.map((doc) => PackageModel.fromMap(doc.data())).toList();

      return Right(packages);
    } catch (e) {
      return Left(ServerFailure("Failed to get packages: $e"));
    }
  }

  @override
  Future<Either<Failures, void>> deletePackage(String packageId) async {
    try {
      final docRef = firestore.collection("packages").doc(packageId);

      final doc = await docRef.get();
      if (!doc.exists) {
        return Left(ServerFailure("Package with ID $packageId does not exist"));
      }

      await docRef.delete();
      return Right(null);
    } catch (e) {
      return Left(ServerFailure("Failed to delete package: $e"));
    }
  }
}
