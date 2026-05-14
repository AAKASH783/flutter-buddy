import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_buddy/flutter_buddy.dart';

void main() {
  group('Validation Module', () {
    test('Email Validation', () {
      final validator = BuddyValidator().email();
      expect(validator.validate('test@example.com'), null);
      expect(validator.validate('invalid-email'), isNotNull);
    });

    test('Indian PAN Validation', () {
      final validator = BuddyValidator().indianPAN();
      expect(validator.validate('ABCDE1234F'), null);
      expect(validator.validate('12345ABCDE'), isNotNull);
    });

    test('Indian Aadhaar Validation', () {
      final validator = BuddyValidator().indianAadhaar();
      expect(validator.validate('223456789012'), null);
      expect(validator.validate('123456789012'), isNotNull); // Starts with 1 (invalid)
    });
  });

  group('Utility Module', () {
    test('Indian Currency Formatting', () {
      expect(BuddyUtils.formatIndianCurrency(1234567), '₹12,34,567.00');
    });

    test('String Extensions', () {
      expect('hello'.capitalize(), 'Hello');
      expect('123'.isNumeric, true);
      expect('abc'.isNumeric, false);
    });
  });

  group('App Update Module', () {
    test('Version Comparison', () {
      expect(BuddyUpdate.isUpdateAvailable('1.0.0', '1.1.0'), true);
      expect(BuddyUpdate.isUpdateAvailable('1.2.0', '1.1.0'), false);
      expect(BuddyUpdate.isUpdateAvailable('1.0.0', '1.0.0'), false);
    });
  });
}
