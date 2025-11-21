enum VehicleType {
  truck,
  van,
  car,
  motorcycle,
  bus;

  String get title {
    switch (this) {
      case VehicleType.truck:
        return 'Truck';
      case VehicleType.van:
        return 'Van';
      case VehicleType.car:
        return 'Car';
      case VehicleType.motorcycle:
        return 'Motorcycle';
      case VehicleType.bus:
        return 'Bus';
    }
  }

  String get toFirebaseValue {
    switch (this) {
      case VehicleType.truck:
        return 'truck';
      case VehicleType.van:
        return 'van';
      case VehicleType.car:
        return 'car';
      case VehicleType.motorcycle:
        return 'motorcycle';
      case VehicleType.bus:
        return 'bus';
    }
  }

  static VehicleType fromFirebaseValue(String value) {
    switch (value) {
      case 'truck':
        return VehicleType.truck;
      case 'van':
        return VehicleType.van;
      case 'car':
        return VehicleType.car;
      case 'motorcycle':
        return VehicleType.motorcycle;
      case 'bus':
        return VehicleType.bus;
      default:
        return VehicleType.truck;
    }
  }
}
