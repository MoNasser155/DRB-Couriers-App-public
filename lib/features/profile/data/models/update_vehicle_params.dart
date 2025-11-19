import '../../../../core/enums/vehicle_type.dart';

class UpdateVehicleParams {
  final String userId;
  final VehicleType? vehicleType;
  final String? vehicleNumber;
  final String? licenseNumber;
  final String? licenseImageUrl;

  UpdateVehicleParams({
    required this.userId,
    this.vehicleType,
    this.vehicleNumber,
    this.licenseNumber,
    this.licenseImageUrl,
  });

  Map<String, dynamic> toMap() {
    final map = <String, dynamic>{};
    if (vehicleType != null) map['vehicleType'] = vehicleType!.toFirebaseValue;
    if (vehicleNumber != null) map['vehicleNumber'] = vehicleNumber;
    if (licenseNumber != null) map['licenseNumber'] = licenseNumber;
    if (licenseImageUrl != null) map['licenseImageUrl'] = licenseImageUrl;
    return map;
  }
}
