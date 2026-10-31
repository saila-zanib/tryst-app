import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../services/user_service.dart';

// Keeps the current user's online / last seen status up to date
class UserStatusProvider extends ChangeNotifier with WidgetsBindingObserver {
  final UserService _userService = UserService();
  final AuthService _authService = AuthService();

  bool _started = false;

  // Call once after login (when the main screens open)
  void start() {
    if (_started || _authService.currentUser == null) return;
    _started = true;
    WidgetsBinding.instance.addObserver(this);
    _setStatus(true);
  }

  // Call on logout, BEFORE signing out
  Future<void> stop() async {
    if (!_started) return;
    WidgetsBinding.instance.removeObserver(this);
    _started = false;
    await _setStatus(false);
  }

  // Runs when the app goes to background / comes back
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _setStatus(true);
    } else if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.hidden ||
        state == AppLifecycleState.detached) {
      _setStatus(false);
    }
  }

  Future<void> _setStatus(bool isOnline) async {
    final uid = _authService.currentUser?.uid;
    if (uid == null) return;
    try {
      await _userService.updateOnlineStatus(uid, isOnline);
    } catch (e) {
      debugPrint('Online status error: $e');
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }
}