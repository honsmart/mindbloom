/// NotificationService — stub implementation.
/// flutter_local_notifications is removed to avoid Android SDK compatibility
/// issues. Re-add the package and implement when targeting production.
class NotificationService {
  NotificationService._();
  static final NotificationService instance = NotificationService._();

  Future<void> init() async {
    // No-op — notifications not configured yet
  }

  Future<void> requestPermissions() async {
    // No-op
  }

  Future<void> showNotification({
    required int id,
    required String title,
    required String body,
  }) async {
    // No-op
  }

  Future<void> scheduleDailyMoodReminder({
    required int hour,
    required int minute,
  }) async {
    // No-op
  }

  Future<void> scheduleDailyAssertion() async {
    // No-op
  }

  Future<void> cancelAll() async {
    // No-op
  }
}
