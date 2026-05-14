/// A clean interface for event and screen tracking in Flutter Buddy.
class BuddyAnalytics {
  static final List<BuddyAnalyticsProvider> _providers = [];

  /// Adds an analytics provider (e.g. Logger, Firebase, Mixpanel).
  static void addProvider(BuddyAnalyticsProvider provider) {
    _providers.add(provider);
  }

  /// Logs a custom event.
  static void logEvent(String name, {Map<String, dynamic>? parameters}) {
    for (var provider in _providers) {
      provider.logEvent(name, parameters: parameters);
    }
  }

  /// Tracks a screen view.
  static void setScreen(String screenName) {
    for (var provider in _providers) {
      provider.setScreen(screenName);
    }
  }
}

/// Abstract class for analytics providers.
abstract class BuddyAnalyticsProvider {
  void logEvent(String name, {Map<String, dynamic>? parameters});
  void setScreen(String screenName);
}

/// A default provider that prints events to the console.
class BuddyLoggerAnalytics extends BuddyAnalyticsProvider {
  @override
  void logEvent(String name, {Map<String, dynamic>? parameters}) {
    print('📊 [Analytics] Event: $name | Params: $parameters');
  }

  @override
  void setScreen(String screenName) {
    print('🖼️ [Analytics] Screen: $screenName');
  }
}
