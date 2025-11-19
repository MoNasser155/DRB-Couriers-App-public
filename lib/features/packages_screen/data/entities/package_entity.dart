class PackageEntity {
  final String packageId;
  final String userId;
  final String courierId;
  final String deliveryType;
  final String status;

  final Map<String, dynamic> pickupLocation;
  final Map<String, dynamic> dropOffLocation;

  // DETAILS
  final bool isFragile;
  final String size;
  final String weight;
  final String packageContent;

  // PAYMENT
  final String paymentMethod;
  final String paymentId;
  final String paymentStatus;

  final double price;
  final String notes;
  final String createdAt;
  final String? deliveredAt;

  final RecipientInfo recipientInfo;

  final String? reviewId;

  PackageEntity({
    required this.packageId,
    required this.userId,
    required this.courierId,
    required this.deliveryType,
    required this.status,
    required this.pickupLocation,
    required this.dropOffLocation,
    required this.isFragile,
    required this.size,
    required this.weight,
    required this.packageContent,
    required this.paymentMethod,
    required this.paymentId,
    required this.paymentStatus,
    required this.price,
    required this.notes,
    required this.createdAt,
    this.deliveredAt,
    required this.recipientInfo,
    this.reviewId,
  });
}

class RecipientInfo {
  final String name;
  final String phone;
  final String address;

  RecipientInfo({
    required this.name,
    required this.phone,
    required this.address,
  });

  factory RecipientInfo.fromMap(Map<String, dynamic> map) {
    return RecipientInfo(
      name: map['name'] ?? '',
      phone: map['phone'] ?? '',
      address: map['address'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {"name": name, "phone": phone, "address": address};
  }
}
