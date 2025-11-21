import 'package:courier_app/features/packages_screen/data/entities/package_entity.dart';
import 'package:dartz/dartz.dart';

abstract class OrdersRepository {
  Stream<Either<String, List<PackageEntity>>> getAcceptedOrders(
    String courierId,
  );
  Future<Either<String, void>> markAsDelivered(String packageId);
}
