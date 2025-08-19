class CustomValidation{

  static String? nullValidator(String? value, {String? customMessage}) {
    if (value == null || value.trim().isEmpty) {
      return customMessage ?? 'Please enter a value';
    }
    return null;
  }

  static String? emailValidator(String? value, {String? customMessage}) {
    final nullValidationResult =
    nullValidator(value, customMessage: customMessage);
    if (nullValidationResult != null) {
      return customMessage ?? 'Please enter an email address';
    }

    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(value!)) {
      return customMessage ?? 'Please enter a valid email address';
    }
    return null;
  }
}
