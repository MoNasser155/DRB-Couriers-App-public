import 'package:courier_app/core/helpers/helper_methods/app_regex.dart';

class Validators {
  static String? validateEmpty(String? value) {
    if (value == null || value.isEmpty) {
      return 'This field is required';
    }
    return null;
  }

  static String? validateName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Name is required';
    } else if (value.length < 2) {
      return 'Name must be at least 2 characters';
    }
    return null;
  }

  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'This field is required';
    } else if (!AppRegex.isEmailValid(value)) {
      return 'Please enter a valid email';
    }
    return null;
  }

  static String? validatePhone(String? value) {
    if (value?.trim().isEmpty ?? true) {
      return 'Please enter phone';
    } else if (!AppRegex.isPhoneNumberValid(value!) || value.length < 10) {
      return 'Invalid phone format or length must be less than 10';
    }
    return null;
  }

  static String? validateLoginPassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'This field is required';
    }
    return null;
  }

  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Psst! You need to create a password.';
    }
    final List<String> missingRequirements = [];

    if (value.length < 8) {
      missingRequirements.add('At least 8 characters');
    }

    if (!value.contains(RegExp(r'[A-Z]'))) {
      missingRequirements.add('An uppercase letter (A-Z)');
    }

    if (!value.contains(RegExp(r'[0-9]'))) {
      missingRequirements.add('A number (0-9)');
    }

    if (!value.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
      missingRequirements.add('A special character (@, \$, !, etc.)');
    }

    if (missingRequirements.isNotEmpty) {
      final String missingText = missingRequirements.join(',\n- ');
      return 'Your password is a bit shy! It\'s missing: $missingText';
    }

    return null;
  }

  static String? validateConfirmPassword(String? value, String password) {
    if (value == null || value.isEmpty) {
      return 'Confirm your password';
    } else if (value != password) {
      return 'Password does not match';
    }
    return null;
  }

  static String? validateOtp(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter the OTP';
    } else if (value.length != 6) {
      return 'The OTP must be 6 digits long';
    }
    return null;
  }

  static String? validateVisa(String? value) {
    if (value == null || value.isEmpty) {
      return 'This field is required';
    }
    final visaRegex = RegExp(r'^\d{16}$');
    if (!visaRegex.hasMatch(value)) {
      return 'Please enter a valid card number';
    }
    return null;
  }

  static String? validateNationalID(String? value) {
    if (value == null || value.isEmpty) {
      return 'This field is required';
    }
    final visaRegex = RegExp(r'^\d{14}$');
    if (!visaRegex.hasMatch(value)) {
      return 'Please enter a valid National ID';
    }
    return null;
  }

  static String? validateCvv(String? value) {
    if (value == null || value.isEmpty) {
      return 'This field is required';
    }
    final cvvRegex = RegExp(r'^\d{3}$');
    if (!cvvRegex.hasMatch(value)) {
      return 'Please enter a valid CVV';
    }
    return null;
  }
}
