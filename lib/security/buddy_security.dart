/// Unified interface for app security in Flutter Buddy.
class BuddySecurity {
  static BuddySecurityProvider? _provider;

  /// Sets the security provider.
  static void setProvider(BuddySecurityProvider provider) {
    _provider = provider;
  }

  /// Checks if the device is rooted or jailbroken.
  static Future<bool> isDeviceCompromised() async {
    return await _provider?.isDeviceCompromised() ?? false;
  }

  /// Prevents screenshots from being taken (Android only/Platform specific).
  static Future<void> preventScreenshots(bool prevent) async {
    await _provider?.preventScreenshots(prevent);
  }
}

/// Abstract class for security providers.
abstract class BuddySecurityProvider {
  Future<bool> isDeviceCompromised();
  Future<void> preventScreenshots(bool prevent);
}
