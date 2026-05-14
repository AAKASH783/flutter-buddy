import 'dart:convert';
import 'dart:io';
import '../core/buddy.dart';

/// A lightweight key-value storage system for Flutter Buddy.
/// 
/// Uses [dart:io] for file persistence.
class BuddyStorage {
  static Map<String, dynamic> _cache = {};
  static File? _storageFile;

  /// Initializes the storage. 
  /// Loads data from the file if [Buddy.config.storagePath] is set.
  static Future<void> init() async {
    final path = Buddy.config.storagePath;
    if (path == null) return;

    _storageFile = File('$path/buddy_storage.json');
    if (await _storageFile!.exists()) {
      try {
        final content = await _storageFile!.readAsString();
        _cache = jsonDecode(content);
      } catch (e) {
        _cache = {};
      }
    }
  }

  /// Saves a value to storage.
  static Future<void> write(String key, dynamic value) async {
    _cache[key] = value;
    await _saveToDisk();
  }

  /// Reads a value from storage.
  static T? read<T>(String key) {
    return _cache[key] as T?;
  }

  /// Removes a key from storage.
  static Future<void> remove(String key) async {
    _cache.remove(key);
    await _saveToDisk();
  }

  /// Clears all stored data.
  static Future<void> clear() async {
    _cache.clear();
    await _saveToDisk();
  }

  static Future<void> _saveToDisk() async {
    if (_storageFile == null) return;
    try {
      await _storageFile!.writeAsString(jsonEncode(_cache));
    } catch (e) {
      // Log error if needed
    }
  }
}
