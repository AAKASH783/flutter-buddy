import 'dart:io';

/// Unified interface for media handling in Flutter Buddy.
class BuddyMedia {
  static BuddyMediaProvider? _provider;

  /// Sets the media provider (e.g. using image_picker).
  static void setProvider(BuddyMediaProvider provider) {
    _provider = provider;
  }

  /// Picks an image from the gallery.
  static Future<File?> pickImage() async {
    return _provider?.pickImage();
  }

  /// Compresses an image file.
  static Future<File?> compressImage(File file, {int quality = 80}) async {
    return _provider?.compressImage(file, quality: quality);
  }
}

/// Abstract class for media providers.
abstract class BuddyMediaProvider {
  Future<File?> pickImage();
  Future<File?> compressImage(File file, {int quality = 80});
}
