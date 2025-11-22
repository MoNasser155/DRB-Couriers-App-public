enum Payment {
  cash,
  visa;

  String get firebaseValue {
    switch (this) {
      case Payment.cash:
        return 'cash';
      case Payment.visa:
        return 'visa';
    }
  }

  String get title {
    switch (this) {
      case Payment.cash:
        return 'Cash';
      case Payment.visa:
        return 'Visa';
    }
  }

  static Payment fromFirebaseValue(String value) {
    switch (value) {
      case 'cash':
        return Payment.cash;
      case 'visa':
        return Payment.visa;
      default:
        throw ArgumentError('Invalid payment method: $value');
    }
  }
}
