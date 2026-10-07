import '../../../constants/app_strings.dart';

class ProfileValidation {
  ProfileValidation._(); // no object needed, only static methods

  static String? validateName(String? value) {
    if ((value?.trim() ?? '').isEmpty) return AppStrings.nameRequired;
    return null;
  }

  static String? validateUsername(String? value) {
    final username = value?.trim() ?? '';
    if (username.isEmpty) return AppStrings.usernameRequired;
    if (username.contains(' ')) return AppStrings.usernameNoSpaces;
    return null;
  }

  // Checks name and username, returns the first error (or null if all good)
  static String? validateProfile({
    required String name,
    required String username,
  }) {
    // Both empty → one general message
    if (name.trim().isEmpty && username.trim().isEmpty) {
      return AppStrings.enterNameAndUsername;
    }
    return validateName(name) ?? validateUsername(username);
  }
}