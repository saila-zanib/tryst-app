import '../../../constants/app_strings.dart';

class LoginValidation {
  LoginValidation._(); // no object needed, only static methods

  // Returns an error message, or null if email is valid
  static String? validateEmail(String? value) {
    final email = value?.trim() ?? '';
    if (email.isEmpty) return AppStrings.emailRequired;

    final emailRegex = RegExp(r'^[\w\.\-]+@([\w\-]+\.)+[\w\-]{2,}$');
    if (!emailRegex.hasMatch(email)) return AppStrings.invalidEmail;

    return null;
  }

  // Returns an error message, or null if password is valid
  static String? validatePassword(String? value) {
    final password = value ?? '';
    if (password.isEmpty) return AppStrings.passwordRequired;
    if (password.length < 6) return AppStrings.passwordTooShort;
    return null;
  }

  // Checks both fields, returns the first error (or null if all good)
  static String? validateLogin({
    required String email,
    required String password,
  }) {
    return validateEmail(email) ?? validatePassword(password);
  }
}