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
    required super.recipientInfo,
    super.reviewId,
  });

  factory PackageModel.fromMap(Map<String, dynamic> map) {
    return PackageModel(
      packageId: map['package_id'] ?? '',
      userId: map['user_id'] ?? '',
      courierId: map['courier_id'] ?? '',
      deliveryType: map['delivery_type'] ?? '',
      status: map['status'] ?? '',

      pickupLocation: map['pickup_location'] ?? {},
      dropOffLocation: map['drop_off_location'] ?? {},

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

      recipientInfo:
          map['recipient_info'] != null
              ? RecipientInfo.fromMap(map['recipient_info'])
              : RecipientInfo(name: '', phone: '', address: ''),

      reviewId: map['review_id'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "package_id": packageId,
      "user_id": userId,
      "courier_id": courierId,
      "delivery_type": deliveryType,
      "status": status,

      "pickup_location": pickupLocation,
      "drop_off_location": dropOffLocation,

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

      "recipient_info": recipientInfo.toMap(),
      "review_id": reviewId,
    };
  }
}
