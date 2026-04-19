import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';
import '../../../core/models/user_model.dart';
import '../../../core/services/storage_service.dart';
import '../../../core/services/email_service.dart';
import '../../../core/services/biometric_service.dart';

enum AuthStatus { initial, loading, authenticated, unauthenticated, error }

class AuthProvider extends ChangeNotifier {
  AuthStatus _status = AuthStatus.initial;
  UserModel? _user;
  String? _errorMessage;
  bool _isOnboardingDone = false;

  final GoogleSignIn _googleSignIn = GoogleSignIn(scopes: ['email', 'profile']);

  AuthStatus get status => _status;
  UserModel? get user => _user;
  String? get errorMessage => _errorMessage;
  bool get isLoggedIn => _user != null && StorageService.instance.isLoggedIn;
  bool get isOnboardingDone => _isOnboardingDone;
  bool get isLoading => _status == AuthStatus.loading;

  AuthProvider() {
    _loadFromStorage();
  }

  void _loadFromStorage() {
    _isOnboardingDone = StorageService.instance.isOnboardingDone;
    final savedUser = StorageService.instance.getUser();
    if (savedUser != null && StorageService.instance.isLoggedIn) {
      _user = savedUser;
      _status = AuthStatus.authenticated;
    } else {
      _status = AuthStatus.unauthenticated;
    }
    notifyListeners();
  }

  // ── Sign Up with email ─────────────────────────────────────────
  Future<bool> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    _setLoading();
    try {
      // Send OTP via SMTP
      final sent = await EmailService.instance.sendOtp(email);
      if (sent) {
        // Temporarily store registration data
        _pendingName = name;
        _pendingEmail = email;
        _pendingPassword = password;
        _status = AuthStatus.initial;
        notifyListeners();
        return true;
      }
      _setError('Failed to send verification email');
      return false;
    } catch (e) {
      _setError('Sign up failed: ${e.toString()}');
      return false;
    }
  }

  String? _pendingName;
  String? _pendingEmail;
  String? _pendingPassword;
  String? _pendingResetEmail;

  // ── Verify OTP ─────────────────────────────────────────────────
  Future<bool> verifyOtp(String otp) async {
    _setLoading();
    try {
      final isValid = EmailService.instance.verifyOtp(_pendingEmail ?? '', otp);
      if (isValid) {
        final user = UserModel(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          name: _pendingName ?? '',
          email: _pendingEmail ?? '',
        );
        await _finalizeLogin(user);
        return true;
      }
      _setError('Invalid or expired OTP');
      return false;
    } catch (e) {
      _setError('Verification failed');
      return false;
    }
  }

  // ── Resend OTP ─────────────────────────────────────────────────
  Future<bool> resendOtp() async {
    if (_pendingEmail == null) return false;
    return EmailService.instance.sendOtp(_pendingEmail!);
  }

  int get otpRemainingSeconds =>
      EmailService.instance.getRemainingSeconds(_pendingEmail ?? '');

  String get pendingEmail => _pendingEmail ?? '';
  String get pendingResetEmail => _pendingResetEmail ?? '';

  // ── Forgot Password ────────────────────────────────────────────
  Future<bool> requestPasswordReset(String email) async {
    _setLoading();
    try {
      final sent = await EmailService.instance.sendOtp(email.trim());
      if (!sent) {
        _setError('Failed to send reset code');
        return false;
      }
      _pendingResetEmail = email.trim();
      _status = AuthStatus.initial;
      _errorMessage = null;
      notifyListeners();
      return true;
    } catch (e) {
      _setError('Failed to request password reset');
      return false;
    }
  }

  Future<bool> verifyResetOtp(String otp) async {
    _setLoading();
    try {
      final email = _pendingResetEmail ?? '';
      if (email.isEmpty) {
        _setError('No reset request found');
        return false;
      }
      final isValid = EmailService.instance.verifyOtp(email, otp);
      if (!isValid) {
        _setError('Invalid or expired OTP');
        return false;
      }
      _status = AuthStatus.initial;
      _errorMessage = null;
      notifyListeners();
      return true;
    } catch (e) {
      _setError('Verification failed');
      return false;
    }
  }

  Future<bool> resendResetOtp() async {
    final email = _pendingResetEmail;
    if (email == null || email.isEmpty) return false;
    return EmailService.instance.sendOtp(email);
  }

  Future<bool> resetPassword({
    required String newPassword,
    required String confirmPassword,
  }) async {
    _setLoading();
    try {
      final email = _pendingResetEmail ?? '';
      if (email.isEmpty) {
        _setError('No reset request found');
        return false;
      }
      if (newPassword.length < 6) {
        _setError('Password must be at least 6 characters');
        return false;
      }
      if (newPassword != confirmPassword) {
        _setError('Passwords do not match');
        return false;
      }

      final savedUser = StorageService.instance.getUser();
      if (savedUser == null || savedUser.email != email) {
        _setError('No account found for this email');
        return false;
      }

      _pendingResetEmail = null;
      _status = AuthStatus.unauthenticated;
      _errorMessage = null;
      notifyListeners();
      return true;
    } catch (e) {
      _setError('Failed to reset password');
      return false;
    }
  }

  // ── Login with email ───────────────────────────────────────────
  Future<bool> login({
    required String emailOrName,
    required String password,
  }) async {
    _setLoading();
    try {
      final identifier = emailOrName.trim();
      if (identifier.isEmpty || password.trim().isEmpty) {
        _setError('Email/username and password are required');
        return false;
      }

      final savedUser = StorageService.instance.getUser();
      if (savedUser == null) {
        _setError('No account found. Please sign up first.');
        return false;
      }

      final matchesUser =
          savedUser.email.toLowerCase() == identifier.toLowerCase() ||
              savedUser.name.toLowerCase() == identifier.toLowerCase();

      if (!matchesUser) {
        _setError('No account found for these credentials');
        return false;
      }

      await _finalizeLogin(savedUser);
      return true;
    } catch (e) {
      _setError('Login failed');
      return false;
    }
  }

  // ── Google Sign In ─────────────────────────────────────────────
  Future<bool> signInWithGoogle() async {
    _setLoading();
    try {
      final googleUser = await _googleSignIn.signIn();
      if (googleUser == null) {
        _status = AuthStatus.unauthenticated;
        notifyListeners();
        return false;
      }
      final user = UserModel(
        id: googleUser.id,
        name: googleUser.displayName ?? 'User',
        email: googleUser.email,
        photoUrl: googleUser.photoUrl,
      );
      await _finalizeLogin(user);
      return true;
    } catch (e) {
      _setError('Google sign in failed: ${e.toString()}');
      return false;
    }
  }

  // ── Biometric Auth ─────────────────────────────────────────────
  Future<bool> authenticateWithBiometric() async {
    final result = await BiometricService.instance.authenticate();
    return result;
  }

  // ── Update user settings ───────────────────────────────────────
  Future<void> updateFaceId(bool enabled) async {
    if (_user == null) return;
    _user = _user!.copyWith(faceIdEnabled: enabled);
    await StorageService.instance.saveUser(_user!);
    notifyListeners();
  }

  Future<void> updateAppPassword(bool enabled) async {
    if (_user == null) return;
    _user = _user!.copyWith(appPasswordEnabled: enabled);
    await StorageService.instance.saveUser(_user!);
    notifyListeners();
  }

  Future<void> updatePushNotifications(bool enabled) async {
    if (_user == null) return;
    _user = _user!.copyWith(pushNotificationsEnabled: enabled);
    await StorageService.instance.saveUser(_user!);
    notifyListeners();
  }

  Future<void> updateDailyAssertion(bool enabled) async {
    if (_user == null) return;
    _user = _user!.copyWith(dailyAssertionReminder: enabled);
    await StorageService.instance.saveUser(_user!);
    notifyListeners();
  }

  Future<void> updateProfile({
    String? name,
    String? phone,
    String? dateOfBirth,
  }) async {
    if (_user == null) return;
    _user = _user!.copyWith(name: name, phone: phone, dateOfBirth: dateOfBirth);
    await StorageService.instance.saveUser(_user!);
    notifyListeners();
  }

  // ── Onboarding ─────────────────────────────────────────────────
  Future<void> completeOnboarding() async {
    _isOnboardingDone = true;
    await StorageService.instance.setOnboardingDone();
    notifyListeners();
  }

  // ── Logout ─────────────────────────────────────────────────────
  Future<void> logout() async {
    try {
      await _googleSignIn.signOut();
    } catch (_) {}
    await StorageService.instance.setLoggedIn(false);
    _user = null;
    _status = AuthStatus.unauthenticated;
    notifyListeners();
  }

  // ── Helpers ────────────────────────────────────────────────────
  Future<void> _finalizeLogin(UserModel user) async {
    _user = user;
    await StorageService.instance.saveUser(user);
    await StorageService.instance.setLoggedIn(true);
    _status = AuthStatus.authenticated;
    _errorMessage = null;
    notifyListeners();
  }

  void _setLoading() {
    _status = AuthStatus.loading;
    _errorMessage = null;
    notifyListeners();
  }

  void _setError(String message) {
    _status = AuthStatus.error;
    _errorMessage = message;
    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
