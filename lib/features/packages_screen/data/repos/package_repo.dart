import 'package:courier_app/features/packages_screen/data/entities/package_entity.dart';
import 'package:courier_app/features/packages_screen/presentation/failures.dart';
import 'package:dart_either/dart_either.dart';

abstract class PackageRepo {
  Future<Either<Failures, void>> addPackage(PackageEntity package);
  Future<Either<Failures, List<PackageEntity>>> getAllPackages(
    String? courirId,
  );
  Future<Either<Failures, PackageEntity>> getPackageByTrackingId(
    String trackingId,
  );
  Future<Either<Failures, void>> deletePackage(String packageId);
}
