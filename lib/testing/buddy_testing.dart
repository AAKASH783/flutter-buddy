import '../network/buddy_network.dart';
import 'dart:math';

/// Helpers for testing and mocking in Flutter Buddy.
class BuddyTesting {
  /// Generates fake data for testing.
  static final BuddyFakeData fake = BuddyFakeData();
}

class BuddyFakeData {
  final _random = Random();

  /// Returns a fake Indian Name.
  String name() {
    final names = ['Rahul Sharma', 'Anjali Gupta', 'Vikram Singh', 'Priya Patel', 'Amit Verma'];
    return names[_random.nextInt(names.length)];
  }

  /// Returns a fake 10-digit PAN number.
  String pan() {
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
    String part1 = List.generate(5, (_) => chars[_random.nextInt(chars.length)]).join();
    String part2 = List.generate(4, (_) => _random.nextInt(10)).join();
    String part3 = chars[_random.nextInt(chars.length)];
    return '$part1$part2$part3';
  }

  /// Returns a fake 12-digit Aadhaar number.
  String aadhaar() {
    String part1 = (_random.nextInt(8) + 2).toString(); // Start with 2-9
    String rest = List.generate(11, (_) => _random.nextInt(10)).join();
    return '$part1$rest';
  }
}

/// A mock interceptor to simulate API responses.
class BuddyMockInterceptor extends BuddyNetworkInterceptor {
  final Map<String, BuddyResponse> _mocks = {};

  void addMock(String path, BuddyResponse response) {
    _mocks[path] = response;
  }

  @override
  void onResponse(BuddyResponse response) {
    // In a real mock interceptor, we might override the response before it reaches the caller.
    // For simplicity, we just log here.
  }
}
