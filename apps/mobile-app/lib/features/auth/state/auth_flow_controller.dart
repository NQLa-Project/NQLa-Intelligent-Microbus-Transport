import 'package:material_ui/material_ui.dart';

/// User role selectable during registration (`راكب` / `سواق`).
enum AuthRole {
  rider('راكب'),
  driver('سواق');

  const AuthRole(this.labelAr);
  final String labelAr;
}

/// Which auth step sent the user to phone OTP verification.
enum VerificationOrigin {
  signIn,
  signUp,
  forgotPassword,
}

/// Holds transient state across the Onboarding & Auth screen flow so entered
/// details carry forward cleanly into Verify Phone and Account Ready.
class AuthFlowController extends ChangeNotifier {
  AuthRole _role = AuthRole.rider;
  String _fullName = '';
  String _phoneDigits = '1001234567';
  String _countryCode = '+20';
  String _languageLabel = 'العربية (مصر)';
  VerificationOrigin _verificationOrigin = VerificationOrigin.signUp;

  AuthRole get role => _role;
  String get fullName => _fullName;
  String get phoneDigits => _phoneDigits;
  String get countryCode => _countryCode;
  String get languageLabel => _languageLabel;
  VerificationOrigin get verificationOrigin => _verificationOrigin;

  /// Friendly first name shown on Account Ready (falls back to `أحمد`).
  String get displayFirstName {
    final trimmed = _fullName.trim();
    if (trimmed.isEmpty) return 'أحمد';
    return trimmed.split(RegExp(r'\s+')).first;
  }

  /// International format shown on Verify Phone: `+20 100 123 4567`.
  String get formattedInternationalPhone =>
      '$_countryCode ${formatNationalDigits(_phoneDigits)}';

  /// Local Egyptian mobile format shown on Account Ready: `010 1234 5678`.
  String get formattedLocalPhone {
    final digits = _normalizeEgyptDigits(_phoneDigits);
    if (digits.length == 10) {
      final local = '0$digits';
      return '${local.substring(0, 3)} ${local.substring(3, 7)} ${local.substring(7)}';
    }
    return formatNationalDigits(digits);
  }

  void setRole(AuthRole role) {
    if (_role == role) return;
    _role = role;
    notifyListeners();
  }

  void setLanguage(String label) {
    if (_languageLabel == label) return;
    _languageLabel = label;
    notifyListeners();
  }

  void startSignIn({required String rawPhone}) {
    _phoneDigits = _normalizeEgyptDigits(rawPhone);
    _verificationOrigin = VerificationOrigin.signIn;
    notifyListeners();
  }

  void startSignUp({
    required AuthRole role,
    required String fullName,
    required String rawPhone,
  }) {
    _role = role;
    _fullName = fullName.trim();
    _phoneDigits = _normalizeEgyptDigits(rawPhone);
    _verificationOrigin = VerificationOrigin.signUp;
    notifyListeners();
  }

  void startForgotPassword({required String rawPhone}) {
    _phoneDigits = _normalizeEgyptDigits(rawPhone);
    _verificationOrigin = VerificationOrigin.forgotPassword;
    notifyListeners();
  }

  void completeGoogleContinue() {
    _role = AuthRole.rider;
    if (_fullName.trim().isEmpty) {
      _fullName = 'أحمد';
    }
    _phoneDigits = '1012345678';
    _countryCode = '+20';
    _verificationOrigin = VerificationOrigin.signIn;
    notifyListeners();
  }

  /// Strips spaces/formatting and optional leading `0` or `+20` prefix.
  static String normalizeEgyptDigits(String raw) => _normalizeEgyptDigits(raw);

  static String _normalizeEgyptDigits(String raw) {
    var digits = raw.replaceAll(RegExp(r'\D'), '');
    if (digits.startsWith('20') && digits.length >= 12) {
      digits = digits.substring(2);
    }
    if (digits.startsWith('0') && digits.length == 11) {
      digits = digits.substring(1);
    }
    if (digits.isEmpty) return '1001234567';
    return digits;
  }

  /// Formats 10 national digits into `100 123 4567`.
  static String formatNationalDigits(String raw) {
    final d = raw.replaceAll(RegExp(r'\D'), '');
    if (d.length <= 3) return d;
    if (d.length <= 6) return '${d.substring(0, 3)} ${d.substring(3)}';
    final end = d.length > 10 ? 10 : d.length;
    return '${d.substring(0, 3)} ${d.substring(3, 6)} ${d.substring(6, end)}';
  }

  /// Validates an Egyptian mobile number (10 digits starting with `10`/`11`/`12`/`15`,
  /// or 11 digits with leading `0`).
  static bool isValidEgyptianMobile(String raw) {
    var digits = raw.replaceAll(RegExp(r'\D'), '');
    if (digits.startsWith('0') && digits.length == 11) {
      digits = digits.substring(1);
    }
    return RegExp(r'^1[0125]\d{8}$').hasMatch(digits);
  }
}
