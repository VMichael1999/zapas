abstract final class ZValidators {
  static final _emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  static bool isValidEmail(String value) => _emailRegex.hasMatch(value.trim());

  static bool isNotBlank(String value) => value.trim().isNotEmpty;

  static bool isValidPassword(String value) => value.trim().length >= 6;

  static String cardLast4(String cardNumber) {
    final digits = cardNumber.replaceAll(RegExp(r'\D'), '');
    if (digits.length >= 4) {
      return digits.substring(digits.length - 4);
    }
    return digits.padLeft(4, '•');
  }
}
