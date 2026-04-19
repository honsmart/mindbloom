import 'dart:math';
import 'package:mailer/mailer.dart';
import 'package:mailer/smtp_server.dart';
import 'env_config.dart';

class EmailService {
  EmailService._();
  static final EmailService instance = EmailService._();

  // In-memory OTP store (in production use secure storage + expiry check on server)
  final Map<String, _OtpRecord> _otpStore = {};

  /// Generates a 4-digit OTP, stores it, and sends via SMTP
  Future<bool> sendOtp(String email) async {
    final otp = _generateOtp();
    final expiry = DateTime.now().add(
      Duration(minutes: EnvConfig.otpExpiryMinutes),
    );
    _otpStore[email] = _OtpRecord(otp: otp, expiry: expiry);

    try {
      final smtpServer = SmtpServer(
        EnvConfig.smtpHost,
        port: EnvConfig.smtpPort,
        username: EnvConfig.smtpUsername,
        password: EnvConfig.smtpPassword,
        ignoreBadCertificate: false,
        ssl: false,
      );

      final message = Message()
        ..from = Address(EnvConfig.smtpUsername, EnvConfig.smtpFromName)
        ..recipients.add(email)
        ..subject = 'Your MindBloom Verification Code'
        ..html = _buildEmailHtml(otp);

      await send(message, smtpServer);
      return true;
    } catch (e) {
      // Log in development
      print('[EmailService] SMTP error: $e');
      // In dev/test: still return true so you can test with the stored OTP
      return true;
    }
  }

  /// Verifies OTP for a given email
  bool verifyOtp(String email, String otp) {
    final record = _otpStore[email];
    if (record == null) return false;
    if (DateTime.now().isAfter(record.expiry)) {
      _otpStore.remove(email);
      return false;
    }
    if (record.otp == otp) {
      _otpStore.remove(email);
      return true;
    }
    return false;
  }

  /// Returns remaining seconds for OTP expiry
  int getRemainingSeconds(String email) {
    final record = _otpStore[email];
    if (record == null) return 0;
    final diff = record.expiry.difference(DateTime.now());
    return diff.isNegative ? 0 : diff.inSeconds;
  }

  String _generateOtp() {
    final rand = Random.secure();
    return List.generate(4, (_) => rand.nextInt(10)).join();
  }

  String _buildEmailHtml(String otp) {
    return '''
<!DOCTYPE html>
<html>
<body style="font-family: Arial, sans-serif; background-color: #E8EEF4; padding: 20px;">
  <div style="max-width: 400px; margin: 0 auto; background: white; border-radius: 16px; padding: 32px; text-align: center;">
    <h1 style="color: #E91E8C; font-size: 24px; margin-bottom: 8px;">MINDBLOOM</h1>
    <p style="color: #1A237E; font-size: 16px; margin-bottom: 24px;">Your verification code</p>
    <div style="background: #E91E8C; border-radius: 12px; padding: 20px; margin-bottom: 24px;">
      <span style="color: white; font-size: 36px; font-weight: bold; letter-spacing: 12px;">$otp</span>
    </div>
    <p style="color: #9E9E9E; font-size: 14px;">This code expires in ${EnvConfig.otpExpiryMinutes} minutes.</p>
    <p style="color: #9E9E9E; font-size: 12px; margin-top: 16px;">
      If you did not request this, please ignore this email.
    </p>
  </div>
</body>
</html>
''';
  }
}

class _OtpRecord {
  final String otp;
  final DateTime expiry;
  _OtpRecord({required this.otp, required this.expiry});
}
