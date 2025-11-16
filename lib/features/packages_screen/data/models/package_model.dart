import 'package:courier_app/features/packages_screen/data/entities/package_entity.dart';

class PackageModel extends PackageEntity {
  PackageModel({
    required super.packageId,
    required super.userId,
    required super.courierId,
    required super.deliveryType,
    required super.status,
    required super.pickupLocation,
    required super.dropOffLocation,
    required super.isFragile,
    required super.size,
    required super.weight,
    required super.packageContent,
    required super.paymentMethod,
    required super.paymentId,
    required super.paymentStatus,
    required super.price,
    required super.notes,
    required super.createdAt,
    super.deliveredAt,
    super.recipientInfo,
    super.reviewId,
  });

  /// FROM FIREBASE
  factory PackageModel.fromMap(Map<String, dynamic> map) {
    return PackageModel(
      packageId: map['packageId'] ?? '',
      userId: map['userId'] ?? '',
      courierId: map['courierId'] ?? '',
      deliveryType: map['deliveryType'] ?? '',
      status: map['status'] ?? '',
      pickupLocation: map['pickupLocation'] ?? {},
      dropOffLocation: map['dropOffLocation'] ?? {},
      isFragile: map['package_details']?['is_fragile'] ?? false,
      size: map['package_details']?['size'] ?? '',
      weight: map['package_details']?['weight'] ?? '',
      packageContent: map['package_details']?['package_content'] ?? '',
      paymentMethod: map['payment']?['payment_method'] ?? '',
      paymentId: map['payment']?['payment_id'] ?? '',
      paymentStatus: map['payment']?['payment_status'] ?? '',
      price: (map['price'] ?? 0).toDouble(),
      notes: map['notes'] ?? '',
      createdAt: map['created_at'] ?? '',
      deliveredAt: map['delivered_at'],
      recipientInfo: map['recipient_info'],
      reviewId: map['review_id'],
    );
  }

  /// TO FIREBASE
  Map<String, dynamic> toMap() {
    return {
      "packageId": packageId,
      "userId": userId,
      "courierid": courierId,
      "deliveryIype": deliveryType,
      "status": status,
      "pickupLocation": pickupLocation,
      "dropOffLocation": dropOffLocation,

      "package_details": {
        "is_fragile": isFragile,
        "size": size,
        "weight": weight,
        "package_content": packageContent,
      },

      "payment": {
        "payment_method": paymentMethod,
        "payment_id": paymentId,
        "payment_status": paymentStatus,
      },

      "price": price,
      "notes": notes,
      "created_at": createdAt,
      "delivered_at": deliveredAt,
      "recipient_info": recipientInfo,
      "review_id": reviewId,
    };
  }
}
