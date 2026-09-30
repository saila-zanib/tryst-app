import 'dart:async';
import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../services/auth_service.dart';
import '../services/user_service.dart';

class UserProvider extends ChangeNotifier {
  final UserService _userService = UserService();
  final AuthService _authService = AuthService();

  StreamSubscription<List<UserModel>>? _usersSub;

  List<UserModel> _users = [];
  bool _usersLoading = false;
  bool _isSaving = false;
  String? _errorMessage;

  List<UserModel> get users => _users;
  bool get usersLoading => _usersLoading;
  bool get isSaving => _isSaving;
  String? get errorMessage => _errorMessage;

  // Start listening to all users except me (call once)
  void listenToUsers() {
    final uid = _authService.currentUser?.uid;
    if (uid == null || _usersSub != null) return;

    _usersLoading = true;
    notifyListeners();

    _usersSub = _userService.allUsersExcept(uid).listen(
      (list) {
        _users = list;
        _usersLoading = false;
        _errorMessage = null;
        notifyListeners();
      },
      onError: (e) {
        _usersLoading = false;
        _errorMessage = 'Could not load users.';
        notifyListeners();
      },
    );
  }

  // Find a user by ID from the loaded list
  UserModel? getUserById(String uid) {
    for (final user in _users) {
      if (user.uid == uid) return user;
    }
    return null;
  }

  // Save profile — returns true if success
  Future<bool> saveProfile({
    required String name,
    required String username,
    required String bio,
  }) async {
    final user = _authService.currentUser;
    if (user == null) return false;

    _isSaving = true;
    _errorMessage = null;
    notifyListeners();
    try {
      await _userService.saveProfile(
        uid: user.uid,
        name: name,
        username: username,
        bio: bio,
        email: user.email ?? '',
      );
      return true;
    } catch (e) {
      _errorMessage = 'Could not save profile.';
      return false;
    } finally {
      _isSaving = false;
      notifyListeners();
    }
  }

  // Save interests — returns true if success
  Future<bool> saveInterests(List<String> interests) async {
    final user = _authService.currentUser;
    if (user == null) return false;

    _isSaving = true;
    _errorMessage = null;
    notifyListeners();
    try {
      await _userService.saveInterests(user.uid, interests);
      return true;
    } catch (e) {
      _errorMessage = 'Could not save interests.';
      return false;
    } finally {
      _isSaving = false;
      notifyListeners();
    }
  }

  // Call on logout, so the next user doesn't see old data
  void clear() {
    _usersSub?.cancel();
    _usersSub = null;
    _users = [];
    _errorMessage = null;
    notifyListeners();
  }

  @override
  void dispose() {
    _usersSub?.cancel();
    super.dispose();
  }
}