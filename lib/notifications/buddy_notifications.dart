/// Unified interface for local and push notifications in Flutter Buddy.
class BuddyNotification {
  static BuddyNotificationProvider? _provider;

  /// Sets the notification provider.
  static void setProvider(BuddyNotificationProvider provider) {
    _provider = provider;
  }

  /// Shows an immediate local notification.
  static Future<void> show({
    required String title,
    required String body,
    Map<String, dynamic>? data,
  }) async {
    await _provider?.show(title: title, body: body, data: data);
  }

  /// Schedules a notification for a future time.
  static Future<void> schedule({
    required String title,
    required String body,
    required DateTime scheduledDate,
  }) async {
    await _provider?.schedule(title: title, body: body, scheduledDate: scheduledDate);
  }
}

/// Abstract class for notification providers.
abstract class BuddyNotificationProvider {
  Future<void> show({required String title, required String body, Map<String, dynamic>? data});
  Future<void> schedule({required String title, required String body, required DateTime scheduledDate});
}
