import 'package:courier_app/core/helpers/helper_methods/app_regex.dart';
import 'package:courier_app/core/languages/local_keys.g.dart';

class Validators {
  static String? validateEmpty(String? value) {
    if (value == null || value.isEmpty) {
      return LocaleKeys.thisFieldIsRequired;
    }
    return null;
  }

  static String? validateName(String? value) {
    if (value == null || value.isEmpty) {
      return LocaleKeys.nameIsRequired;
    } else if (value.length < 2) {
      return LocaleKeys.nameMustBeAtLeast2Characters;
    }
    return null;
  }

  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return LocaleKeys.thisFieldIsRequired;
    } else if (!AppRegex.isEmailValid(value)) {
      return LocaleKeys.pleaseEnterAValidEmail;
    }
    return null;
  }

  static String? validatePhone(String? value) {
    if (value?.trim().isEmpty ?? true) {
      return LocaleKeys.pleaseEnterPhone;
    } else if (!AppRegex.isPhoneNumberValid(value!) || value.length < 10) {
      return LocaleKeys.invalidPhoneFormatOrLengthMustBeLessThan10;
    }
    return null;
  }

  static String? validateLoginPassword(String? value) {
    if (value == null || value.isEmpty) {
      return LocaleKeys.thisFieldIsRequired;
    }
    return null;
  }

  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return '${LocaleKeys.psst}! ${LocaleKeys.youNeedToCreateAPassword}.';
    } // A list to hold all the missing requirements for password creation.
    final List<String> missingRequirements = [];

    // Check for minimum length of 8 characters.
    if (value.length < 8) {
      missingRequirements.add(LocaleKeys.atLeast8Characters);
    }

    // Check for an uppercase letter.
    if (!value.contains(RegExp(r'[A-Z]'))) {
      missingRequirements.add('${LocaleKeys.anUppercaseLetter} (A-Z)');
    }

    // Check for a number.
    if (!value.contains(RegExp(r'[0-9]'))) {
      missingRequirements.add('${LocaleKeys.aNumber} (0-9)');
    }

    // Check for a special character.
    if (!value.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
      missingRequirements.add('${LocaleKeys.aSpecialCharacter} (@, \$, !, etc.)');
    }

    // If there are any missing requirements, build and return the error message.
    if (missingRequirements.isNotEmpty) {
      // Join the missing parts into a readable list.
      final String missingText = missingRequirements.join(',\n- ');
      return '${LocaleKeys.yourPasswordIsABitShy}! ${LocaleKeys.itsMissing}: $missingText';
    }

    // If all checks pass, the password is valid.
    return null;
  }

  static String? validateConfirmPassword(String? value, String password) {
    if (value == null || value.isEmpty) {
      return LocaleKeys.confirmYourPassword;
    } else if (value != password) {
      return LocaleKeys.passwordDoseNotMatch;
    }
    return null;
  }

  static String? validateOtp(String? value) {
    if (value == null || value.isEmpty) {
      return LocaleKeys.pleaseEnterTheOtp;
    } else if (value.length != 6) {
      return LocaleKeys.theOtpMustBe6DigitsLong;
    }
    return null;
  }

  static String? validateVisa(String? value) {
    if (value == null || value.isEmpty) {
      return LocaleKeys.thisFieldIsRequired;
    }
    final visaRegex = RegExp(r'^\d{16}$');
    if (!visaRegex.hasMatch(value)) {
      return LocaleKeys.pleaseEnterAValidCardNumber;
    }
    return null;
  }
  static String? validateNationalID(String? value) {
    if (value == null || value.isEmpty) {
      return LocaleKeys.thisFieldIsRequired;
    }
    final visaRegex = RegExp(r'^\d{14}$');
    if (!visaRegex.hasMatch(value)) {
      return LocaleKeys.pleaseEnterAValidNationalId;
    }
    return null;
  }

  static String? validateCvv(String? value) {
    if (value == null || value.isEmpty) {
      return LocaleKeys.thisFieldIsRequired;
    }
    final cvvRegex = RegExp(r'^\d{3}$');
    if (!cvvRegex.hasMatch(value)) {
      return LocaleKeys.pleaseEnterAValidCvv;
    }
    return null;
  }
}
