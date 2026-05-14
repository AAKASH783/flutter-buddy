# 📚 Detailed Documentation: Flutter Buddy

Welcome to the comprehensive guide for **Flutter Buddy**. This document covers every module in the ecosystem with copy-paste snippets and configuration tips.

---

## 1. Core Module
The foundation of the ecosystem.

### Initialization
```dart
Buddy.initialize(
  config: BuddyConfig(
    enableLogs: true,
    designSize: const Size(375, 812), // Your Figma design size
    storagePath: '/path/to/save',    // Optional for persistence
  ),
);
```

---

## 2. Validation Module (India-First) 🇮🇳
The most powerful validation system for Indian developers.

### Example: Chainable Validation
```dart
final error = BuddyValidator()
  .required()
  .indianPhone()
  .indianPAN()
  .validate(input);
```

| Validator | Format Checked |
| :--- | :--- |
| `indianAadhaar()` | 12-digit UID |
| `indianPAN()` | ABCDE1234F |
| `indianGST()` | 15-digit GSTIN |
| `indianPhone()` | 10-digit Mobile |
| `indianPincode()` | 6-digit PIN |
| `indianIFSC()` | Bank IFSC Code |
| `upi()` | example@upi |

---

## 3. Responsive Module
Adaptive UI without the headache.

### Extensions
- `.w`: Scaled width.
- `.h`: Scaled height.
- `.sp`: Scaled font size.

### BuddyResponsive Widget
```dart
BuddyResponsive(
  mobile: MobileUI(),
  tablet: TabletUI(),
  desktop: DesktopUI(),
)
```

---

## 4. UI System
Premium, pre-built components.

### Toasts
```dart
BuddyToast.success(context, message: 'Saved successfully');
BuddyToast.error(context, message: 'Connection failed');
```

### Shimmer (Skeleton Loaders)
```dart
BuddyShimmer(
  width: double.infinity,
  height: 200,
  borderRadius: BorderRadius.circular(12),
)
```

### OTP Input Field
```dart
BuddyOTPField(
  length: 6,
  onCompleted: (otp) => print('Verified: $otp'),
)
```

---

## 5. Network Module
A custom HTTP engine built on `HttpClient`.

### GET Request
```dart
final response = await BuddyNetwork.get('/users/1');
if (response.isSuccess) {
  print(response.data);
}
```

### Interceptors
```dart
BuddyNetwork.addInterceptor(MyAuthInterceptor());
```

---

## 6. Storage Module
Fast, file-based persistence.

```dart
await BuddyStorage.write('token', 'xyz_abc');
final token = BuddyStorage.read<String>('token');
```

---

## 7. Animations
```dart
BuddyFadeIn(
  delay: Duration(milliseconds: 300),
  child: MyWidget(),
)

BuddyStaggeredColumn(
  children: [Item1(), Item2(), Item3()],
)
```

---

## 8. Routing & Themes
```dart
// Navigation
BuddyRouter.to(context, LoginPage());

// Theme Access
Color primary = context.primaryColor;
bool isDark = context.isDarkMode;
```

---

## 9. Security & Testing
### Fake Data for Testing
```dart
final fakeUser = BuddyTesting.fake.name();
final fakePAN = BuddyTesting.fake.pan();
```

### Security Interface
```dart
final safe = await BuddySecurity.isDeviceCompromised();
```

---

## 🎮 Example App
For a live demonstration of all these modules, check the `example/` directory.

```bash
flutter run example/lib/main.dart
```
