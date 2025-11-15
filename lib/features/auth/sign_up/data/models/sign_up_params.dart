import '../../../../../core/enums/user_type.dart';
import '../../../../../core/enums/vehicle_type.dart';

class SignUpParams {
  final String username;
  final String email;
  final String phone;
  final String password;
  final DateTime? createdAt;
  final String imageUrl;
  final UserType role;
  final String nationalID;
  final String nationalIDImageUrl;
  final VehicleType vehicleType;
  final String vehicleNumber;
  final String licenseNumber;
  final String licenseImageUrl;

  SignUpParams({
    required this.username,
    required this.email,
    required this.phone,
    required this.password,
    this.createdAt,
    required this.imageUrl,
    required this.role,
    required this.nationalID,
    required this.nationalIDImageUrl,
    required this.vehicleType,
    required this.vehicleNumber,
    required this.licenseNumber,
    required this.licenseImageUrl,
  });

 
}
