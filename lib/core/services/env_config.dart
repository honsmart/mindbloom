import 'package:flutter_dotenv/flutter_dotenv.dart';

class EnvConfig {
  EnvConfig._();

  // Blackbox AI
  static String get blackboxApiUrl =>
      dotenv.env['BLACKBOX_API_URL'] ??
      'https://llm.blackbox.ai/chat/completions';
  static String get blackboxCustomerId =>
      dotenv.env['BLACKBOX_CUSTOMER_ID'] ?? 'cus_ULWRu0H7X1ifY3';
  static String get blackboxModel =>
      dotenv.env['BLACKBOX_MODEL'] ?? 'openrouter/claude-sonnet-4';
  static String get blackboxApiKey => dotenv.env['BLACKBOX_API_KEY'] ?? '';

  // SMTP
  static String get smtpHost => dotenv.env['SMTP_HOST'] ?? 'smtp.gmail.com';
  static int get smtpPort =>
      int.tryParse(dotenv.env['SMTP_PORT'] ?? '587') ?? 587;
  static String get smtpUsername => dotenv.env['SMTP_USERNAME'] ?? '';
  static String get smtpPassword => dotenv.env['SMTP_PASSWORD'] ?? '';
  static String get smtpFromName => dotenv.env['SMTP_FROM_NAME'] ?? 'MindBloom';

  // App
  static String get appName => dotenv.env['APP_NAME'] ?? 'MindBloom';
  static int get otpExpiryMinutes =>
      int.tryParse(dotenv.env['OTP_EXPIRY_MINUTES'] ?? '5') ?? 5;
}
