/// Pure validation functions — return an error string or null.
class Validators {
  Validators._();

  static String? name(String? v) {
    if (v == null || v.trim().isEmpty) return 'Name is required.';
    if (v.trim().length < 2) return 'Name must be at least 2 characters.';
    return null;
  }

  static String? email(String? v) {
    if (v == null || v.trim().isEmpty) return 'Email is required.';
    final re = RegExp(r'^[\w.+-]+@[\w-]+\.[a-zA-Z]{2,}$');
    if (!re.hasMatch(v.trim())) return 'Enter a valid email address.';
    return null;
  }

  /// Exactly 10 digits.
  static String? phone(String? v) {
    if (v == null || v.trim().isEmpty) return 'Phone number is required.';
    final digits = v.trim().replaceAll(RegExp(r'\D'), '');
    if (digits.length != 10) return 'Phone must be exactly 10 digits.';
    return null;
  }

  /// Min 8 chars, at least one digit.
  static String? password(String? v) {
    if (v == null || v.isEmpty) return 'Password is required.';
    if (v.length < 8) return 'Password must be at least 8 characters.';
    if (!v.contains(RegExp(r'\d'))) return 'Password must contain at least one number.';
    return null;
  }

  static String? confirmPassword(String? v, String original) {
    if (v == null || v.isEmpty) return 'Please confirm your password.';
    if (v != original) return 'Passwords do not match.';
    return null;
  }
}
