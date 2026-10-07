import '../../../constants/app_strings.dart';
import 'login_validation.dart';

class SignupValidation {
  SignupValidation._(); // no object needed, only static methods

  static String? validateName(String? value) {
    if ((value?.trim() ?? '').isEmpty) return AppStrings.nameRequired;
    return null;
  }

  static String? validateConfirmPassword(String? password, String? confirm) {
    if ((confirm ?? '').isEmpty) return AppStrings.confirmPasswordRequired;
    if (password != confirm) return AppStrings.passwordsDoNotMatch;
    return null;
  }

  static String? validateTerms(bool agreed) {
    if (!agreed) return AppStrings.agreeToTerms;
    return null;
  }

  // Checks all fields in order, returns the first error (or null if all good)
  static String? validateSignup({
    required String name,
    required String email,
    required String password,
    required String confirmPassword,
    required bool agreedToTerms,
  }) {
    // All fields empty → one general message
    if (name.trim().isEmpty &&
        email.trim().isEmpty &&
        password.isEmpty &&
        confirmPassword.isEmpty) {
      return AppStrings.fillAllFields;
    }

    return validateName(name) ??
        LoginValidation.validateEmail(email) ??
        LoginValidation.validatePassword(password) ??
        validateConfirmPassword(password, confirmPassword) ??
        validateTerms(agreedToTerms);
  }
}