class PackageEntity {
  final String packageId;
  final String userId;
  final String courierId;
  final String deliveryType;
  final String status;
  final Map<String, dynamic> pickupLocation;
  final Map<String, dynamic> dropOffLocation;
  // PACKAGE DETAILS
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

  // RECIPIENT INFO
  final Map<String, dynamic>? recipientInfo;

  // reviews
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
    this.recipientInfo,
    this.reviewId,
  });
}
