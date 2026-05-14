# 🚀 Flutter Buddy

![Flutter Buddy Hero](file:///C:/Users/user1/.gemini/antigravity/brain/3d7cbd24-8870-4380-9580-5160cc91c6ec/flutter_buddy_hero_1778738737768.png)

### **The ultimate ecosystem for Flutter developers.**
Build 80% of your app using only **Flutter Buddy**. One dependency. One consistent API. Zero external packages.

---

## 💎 Why Flutter Buddy?

Flutter Buddy is not just a package; it's a **Developer Experience (DX) Engine**. 
- **Zero Dependencies**: Lightweight, fast, and no version conflicts.
- **India-First**: Built-in validation for Aadhaar, PAN, GST, UPI, and more.
- **Premium UI**: Stunning toasts, dialogs, and staggered animations out of the box.
- **Advanced Core**: Production-ready Network, Storage, and Lifecycle management.

---

## 🛠️ Module Overview

![Modules Infographic](file:///C:/Users/user1/.gemini/antigravity/brain/3d7cbd24-8870-4380-9580-5160cc91c6ec/flutter_buddy_modules_1778738768870.png)

| Module | Purpose | Key API |
| :--- | :--- | :--- |
| **Validation** | India-First & Global | `BuddyValidator().indianPAN().validate()` |
| **Responsive** | Adaptive UI | `BuddyResponsive(mobile: ...)` |
| **Network** | Zero-Dep HTTP | `BuddyNetwork.get('/endpoint')` |
| **Storage** | File-based Key-Value | `BuddyStorage.write('key', 'value')` |
| **UI System** | Premium Toasts/Dialogs | `BuddyToast.success(context, message: 'Done')` |
| **Animations** | Entry & Staggered | `BuddyFadeIn(child: ...)` |

---

## 🚀 Quick Start

### 1. Initialize Buddy
In your `main.dart`, initialize the ecosystem:

```dart
void main() {
  Buddy.initialize(
    config: BuddyConfig(enableLogs: true),
  );
  runApp(const MyApp());
}
```

### 2. Beautiful Validation (India-First)
```dart
TextFormField(
  validator: (val) => BuddyValidator()
    .required()
    .indianPAN()
    .validate(val),
);
```

### 3. Responsive Scaling
```dart
Container(
  width: 100.w,  // Adapts to screen width
  height: 50.h,  // Adapts to screen height
  child: Text('Scaled Text', style: TextStyle(fontSize: 14.sp)),
)
```

### 4. Simple Navigation
```dart
BuddyRouter.to(context, DetailPage());
```

---

## 📦 Documentation

Check out our [Detailed Documentation](file:///d:/Akash%20Sahu/flutter%20buddy/flutter_buddy/DOCUMENTATION.md) for a deep dive into all 24 modules.

---

## 🎮 Explore the Showcase
We've built a full **Example App** located in the `example/` folder. It demonstrates every single module in a live environment.

```bash
cd example
flutter pub get
flutter run
```

---

## 🤝 Contributing
Built with ❤️ for the Flutter community. Feel free to open PRs or report issues!

**#FlutterBuddy #ZeroDependency #IndiaFirst**
