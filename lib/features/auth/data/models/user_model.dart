import 'package:courier_app/core/enums/courier_status.dart';
import 'package:courier_app/core/enums/user_type.dart';

import '../../../../core/enums/vehicle_type.dart';

class UserModel {
  final String? userId;
  final String? fcmToken;
  final String? username;
  final String? email;
  final String? phone;
  final String? createdAt;
  final String? imageUrl;
  final UserType? role;
  final String? nationalID;
  final String? nationalIDImageUrl;
  final VehicleType? vehicleType;
  final bool? isVerified;
  final String? vehicleNumber;
  final String? licenseNumber;
  final String? licenseImageUrl;
  final CourierStatus? status;
  final num? rating;
  final num? totalDeliveries;
  final num? totalEarnings;

  UserModel({
    this.userId,
    this.fcmToken,
    this.username,
    this.email,
    this.phone,
    this.createdAt,
    this.imageUrl,
    this.role,
    this.nationalID,
    this.nationalIDImageUrl,
    this.vehicleType,
    this.isVerified,
    this.vehicleNumber,
    this.licenseNumber,
    this.licenseImageUrl,
    this.status,
    this.rating,
    this.totalDeliveries,
    this.totalEarnings,
  });

  Map<String, dynamic> toFireStore() {
    final data = <String, dynamic>{
      'id': userId,
      'fcmToken': fcmToken,
      'username': username,
      'email': email,
      'phone': phone,
      'createdAt': DateTime.now().toUtc().toString(),
      'imageUrl': imageUrl,
      'role': UserType.courier.toFirebaseValue,
      'nationalID': nationalID,
      'nationalIDImageUrl': nationalIDImageUrl,
      'vehicleType':
          vehicleType?.toFirebaseValue ?? VehicleType.car.toFirebaseValue,
      'vehicleNumber': vehicleNumber,
      'licenseNumber': licenseNumber,
      'licenseImageUrl': licenseImageUrl,
      'isVerified': false,
      'status': CourierStatus.available.toFirebaseValue,
      'rating': 0.0,
      'totalDeliveries': 0,
      'totalEarnings': 0,
    };
    return data;
  }

  factory UserModel.fromFireStore(Map<String, dynamic> data) {
    return UserModel(
      userId: data['id'],
      fcmToken: data['fcmToken'],
      username: data['username'],
      email: data['email'],
      phone: data['phone'],
      imageUrl: data['imageUrl'],
      role: UserType.fromFirbaseValue(data['role']),
      nationalID: data['nationalID'],
      nationalIDImageUrl: data['nationalIDImageUrl'],
      vehicleType: VehicleType.fromFirebaseValue(data['vehicleType']),
      isVerified: data['isVerified'],
      vehicleNumber: data['vehicleNumber'],
      licenseNumber: data['licenseNumber'],
      licenseImageUrl: data['licenseImageUrl'],
      status: CourierStatus.fromFirebaseValue(data['status']),
      rating: data['rating'],
      totalDeliveries: data['totalDeliveries'],
      totalEarnings: data['totalEarnings'],
    );
  }
}
