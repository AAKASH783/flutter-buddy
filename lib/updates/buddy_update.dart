import 'dart:io';

/// A simple update checker for Flutter Buddy.
class BuddyUpdate {
  /// Checks if the current app version is outdated.
  /// 
  /// [currentVersion] should be in format '1.0.0'.
  /// [latestVersion] should be fetched from your backend or a store API.
  static bool isUpdateAvailable(String currentVersion, String latestVersion) {
    List<int> current = currentVersion.split('.').map(int.parse).toList();
    List<int> latest = latestVersion.split('.').map(int.parse).toList();

    for (int i = 0; i < latest.length; i++) {
      if (i >= current.length) return true; // latest has more segments (e.g. 1.0.0.1 vs 1.0.0)
      if (latest[i] > current[i]) return true;
      if (latest[i] < current[i]) return false;
    }
    return false;
  }
}
