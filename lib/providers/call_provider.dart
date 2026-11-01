import 'dart:async';
import 'package:flutter/material.dart';
import '../models/call_model.dart';
import '../services/auth_service.dart';
import '../services/call_service.dart';

class CallProvider extends ChangeNotifier {
  final CallService _callService = CallService();
  final AuthService _authService = AuthService();

  StreamSubscription<List<CallModel>>? _callsSub;

  List<CallModel> _calls = [];
  bool _callsLoading = false;
  String? _errorMessage;

  List<CallModel> get calls => _calls;
  bool get callsLoading => _callsLoading;
  String? get errorMessage => _errorMessage;
  String get currentUid => _authService.currentUser?.uid ?? '';

  // Start listening to my call log (call once)
  void listenToCalls() {
    if (currentUid.isEmpty || _callsSub != null) return;

    _callsLoading = true;
    notifyListeners();

    _callsSub = _callService.callsStream(currentUid).listen(
      (list) {
        _calls = list;
        _callsLoading = false;
        _errorMessage = null;
        notifyListeners();
      },
      onError: (e) {
        _callsLoading = false;
        _errorMessage = 'Could not load calls.';
        debugPrint('Calls error: $e');
        notifyListeners();
      },
    );
  }

  // Save a call record
  Future<void> logCall({
    required String otherUserId,
    required bool isVideo,
  }) async {
    if (currentUid.isEmpty || otherUserId.isEmpty) return;
    try {
      await _callService.logCall(
        callerId: currentUid,
        receiverId: otherUserId,
        isVideo: isVideo,
      );
    } catch (e) {
      debugPrint('Log call error: $e');
    }
  }

  // Call on logout
  void clear() {
    _callsSub?.cancel();
    _callsSub = null;
    _calls = [];
    _errorMessage = null;
    notifyListeners();
  }

  @override
  void dispose() {
    _callsSub?.cancel();
    super.dispose();
  }
}