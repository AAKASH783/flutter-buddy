import 'package:flutter/material.dart';
import 'dart:async';

/// A module to track the app's lifecycle states.
class BuddyLifecycle extends WidgetsBindingObserver {
  static final BuddyLifecycle _instance = BuddyLifecycle._();
  static BuddyLifecycle get instance => _instance;

  BuddyLifecycle._();

  final _stateController = StreamController<AppLifecycleState>.broadcast();

  /// Stream of app lifecycle state changes.
  Stream<AppLifecycleState> get onStateChange => _stateController.stream;

  AppLifecycleState _lastState = AppLifecycleState.resumed;

  /// Returns the current/last known state of the app.
  AppLifecycleState get currentState => _lastState;

  /// Initializes the lifecycle listener.
  void init() {
    WidgetsBinding.instance.addObserver(this);
  }

  /// Disposes the listener.
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _stateController.close();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _lastState = state;
    _stateController.add(state);
    
    // Internal logging
    print('📱 [BuddyLifecycle] State changed to: $state');
  }
}
