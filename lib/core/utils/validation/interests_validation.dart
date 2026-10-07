import '../../../constants/app_strings.dart';

class InterestsValidation {
  InterestsValidation._(); // no object needed, only static methods

  // Returns an error message, or null if at least one is selected
  static String? validateInterests(List<String> selected) {
    if (selected.isEmpty) return AppStrings.selectAtLeastOneInterest;
    return null;
  }
}