/// A chainable validation system for Flutter Buddy.
/// 
/// Example usage:
/// ```dart
/// BuddyValidator()
///   .required()
///   .email()
///   .validate('test@example.com');
/// ```
class BuddyValidator {
  final List<String? Function(String?)> _validations = [];

  /// Validates if the value is not null or empty.
  BuddyValidator required({String message = 'This field is required'}) {
    _validations.add((value) => (value == null || value.isEmpty) ? message : null);
    return this;
  }

  /// Validates if the value is a valid email address.
  BuddyValidator email({String message = 'Enter a valid email address'}) {
    _validations.add((value) {
      if (value == null || value.isEmpty) return null;
      final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
      return emailRegex.hasMatch(value) ? null : message;
    });
    return this;
  }

  /// Validates minimum length.
  BuddyValidator minLength(int length, {String? message}) {
    _validations.add((value) {
      if (value == null || value.isEmpty) return null;
      return value.length < length 
          ? (message ?? 'Minimum $length characters required') 
          : null;
    });
    return this;
  }

  /// --- INDIAN VALIDATORS ---

  /// Validates Indian Aadhaar Card Number (12 digits).
  BuddyValidator indianAadhaar({String message = 'Enter a valid 12-digit Aadhaar number'}) {
    _validations.add((value) {
      if (value == null || value.isEmpty) return null;
      final regex = RegExp(r'^[2-9]{1}[0-9]{3}[0-9]{4}[0-9]{4}$');
      return regex.hasMatch(value) ? null : message;
    });
    return this;
  }

  /// Validates Indian PAN Card Number.
  BuddyValidator indianPAN({String message = 'Enter a valid PAN card number'}) {
    _validations.add((value) {
      if (value == null || value.isEmpty) return null;
      final regex = RegExp(r'^[A-Z]{5}[0-9]{4}[A-Z]{1}$');
      return regex.hasMatch(value) ? null : message;
    });
    return this;
  }

  /// Validates Indian GST Number.
  BuddyValidator indianGST({String message = 'Enter a valid GST number'}) {
    _validations.add((value) {
      if (value == null || value.isEmpty) return null;
      final regex = RegExp(r'^[0-9]{2}[A-Z]{5}[0-9]{4}[A-Z]{1}[1-9A-Z]{1}Z[0-9A-Z]{1}$');
      return regex.hasMatch(value) ? null : message;
    });
    return this;
  }

  /// Validates Indian Phone Number (10 digits).
  BuddyValidator indianPhone({String message = 'Enter a valid 10-digit phone number'}) {
    _validations.add((value) {
      if (value == null || value.isEmpty) return null;
      final regex = RegExp(r'^[6-9]\d{9}$');
      return regex.hasMatch(value) ? null : message;
    });
    return this;
  }

  /// Validates Indian Pincode (6 digits).
  BuddyValidator indianPincode({String message = 'Enter a valid 6-digit Pincode'}) {
    _validations.add((value) {
      if (value == null || value.isEmpty) return null;
      final regex = RegExp(r'^[1-9][0-9]{5}$');
      return regex.hasMatch(value) ? null : message;
    });
    return this;
  }

  /// Validates Indian IFSC Code.
  BuddyValidator indianIFSC({String message = 'Enter a valid IFSC code'}) {
    _validations.add((value) {
      if (value == null || value.isEmpty) return null;
      final regex = RegExp(r'^[A-Z]{4}0[A-Z0-9]{6}$');
      return regex.hasMatch(value) ? null : message;
    });
    return this;
  }

  /// Validates UPI ID.
  BuddyValidator upi({String message = 'Enter a valid UPI ID'}) {
    _validations.add((value) {
      if (value == null || value.isEmpty) return null;
      final regex = RegExp(r'^[\w.-]+@[\w.-]+$');
      return regex.hasMatch(value) ? null : message;
    });
    return this;
  }

  /// Executes the validation chain.
  String? validate(String? value) {
    for (var validation in _validations) {
      final result = validation(value);
      if (result != null) return result;
    }
    return null;
  }
}
