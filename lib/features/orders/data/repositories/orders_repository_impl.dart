import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:courier_app/features/orders/domain/repositories/orders_repository.dart';
import 'package:courier_app/features/packages_screen/data/entities/package_entity.dart';
import 'package:courier_app/features/packages_screen/data/models/package_model.dart';
import 'package:dartz/dartz.dart';

class OrdersRepositoryImpl implements OrdersRepository {
  final FirebaseFirestore _firestore;

  OrdersRepositoryImpl({FirebaseFirestore? firestore})
    : _firestore = firestore ?? FirebaseFirestore.instance;

  @override
  Stream<Either<String, List<PackageEntity>>> getAcceptedOrders(
    String courierId,
  ) {
    return _firestore
        .collection('packages')
        .where('courier_id', isEqualTo: courierId)
        .where('status', isEqualTo: 'accepted')
        .snapshots()
        .map((snapshot) {
          try {
            final packages =
                snapshot.docs
                    .map((doc) => PackageModel.fromMap(doc.data()))
                    .toList();
            packages.sort((a, b) => b.createdAt.compareTo(a.createdAt));
            return right<String, List<PackageEntity>>(packages);
          } catch (e) {
            return left<String, List<PackageEntity>>(e.toString());
          }
        })
        .handleError((error) {
          return left<String, List<PackageEntity>>(error.toString());
        });
  }

  @override
  Future<Either<String, void>> markAsDelivered(String packageId) async {
    try {
      await _firestore.collection('packages').doc(packageId).update({
        'status': 'delivered',
        'delivered_at': DateTime.now().toUtc().toIso8601String(),
      });
      return right(null);
    } catch (e) {
      return left('Failed to mark as delivered: ${e.toString()}');
    }
  }
}
