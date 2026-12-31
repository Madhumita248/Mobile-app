/// Reusable input validation helpers for GasGuard forms.
abstract final class Validators {
  static final RegExp _emailRegex = RegExp(
    r'^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$',
  );
  static final RegExp _digitsOnlyRegex = RegExp(r'^\d{10,15}$');
  static final RegExp _hasLetterRegex = RegExp(r'[A-Za-z]');
  static final RegExp _hasDigitRegex = RegExp(r'\d');

  static String? name(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) return 'Please enter your full name.';
    if (trimmed.length < 2) return 'Name must be at least 2 characters.';
    return null;
  }

  static String? email(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) return 'Please enter your email address.';
    if (!_emailRegex.hasMatch(trimmed)) return 'Enter a valid email address.';
    return null;
  }

  static String? mobile(String? value) {
    final cleaned = (value ?? '').replaceAll(RegExp(r'[\s\-()+]'), '');
    if (cleaned.isEmpty) return 'Please enter your mobile number.';
    if (!_digitsOnlyRegex.hasMatch(cleaned)) {
      return 'Enter a valid 10–15 digit mobile number.';
    }
    return null;
  }

  static String? password(String? value) {
    final raw = value ?? '';
    if (raw.isEmpty) return 'Please create a password.';
    if (raw.length < 8) return 'Password must be at least 8 characters.';
    if (!_hasLetterRegex.hasMatch(raw) || !_hasDigitRegex.hasMatch(raw)) {
      return 'Include at least one letter and one number.';
    }
    return null;
  }

  static String? loginPassword(String? value) {
    if ((value ?? '').isEmpty) return 'Please enter your password.';
    return null;
  }
}
