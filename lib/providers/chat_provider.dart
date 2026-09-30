import 'dart:async';
import 'package:flutter/material.dart';
import '../models/chat_model.dart';
import '../models/message_model.dart';
import '../services/auth_service.dart';
import '../services/chat_service.dart';

class ChatProvider extends ChangeNotifier {
  final ChatService _chatService = ChatService();
  final AuthService _authService = AuthService();

  StreamSubscription<List<ChatModel>>? _chatsSub;
  StreamSubscription<List<MessageModel>>? _messagesSub;

  List<ChatModel> _chats = [];
  List<MessageModel> _messages = [];
  bool _chatsLoading = false;
  bool _messagesLoading = false;
  String? _errorMessage;
  String? _openOtherUserId;

  List<ChatModel> get chats => _chats;
  List<MessageModel> get messages => _messages;
  bool get chatsLoading => _chatsLoading;
  bool get messagesLoading => _messagesLoading;
  String? get errorMessage => _errorMessage;
  String get currentUid => _authService.currentUser?.uid ?? '';

  // ---------- Chats list ----------

  // Start listening to my chats (call once)
  void listenToChats() {
    if (currentUid.isEmpty || _chatsSub != null) return;

    _chatsLoading = true;
    notifyListeners();

    _chatsSub = _chatService.chatsStream(currentUid).listen(
      (list) {
        _chats = list;
        _chatsLoading = false;
        _errorMessage = null;
        notifyListeners();
      },
      onError: (e) {
        _chatsLoading = false;
        _errorMessage = 'Could not load chats.';
        debugPrint('Chats error: $e');
        notifyListeners();
      },
    );
  }

  // ---------- One chat (messages) ----------

  // Call when a chat screen opens
  void openChat(String otherUserId) {
    if (currentUid.isEmpty) return;

    _messagesSub?.cancel();
    _openOtherUserId = otherUserId;
    _messages = [];
    _messagesLoading = true;
    notifyListeners();

    final chatId = _chatService.getChatId(currentUid, otherUserId);
    _messagesSub = _chatService.messagesStream(chatId).listen(
      (list) {
        _messages = list;
        _messagesLoading = false;
        notifyListeners();
      },
      onError: (e) {
        _messagesLoading = false;
        _errorMessage = 'Could not load messages.';
        debugPrint('Messages error: $e');
        notifyListeners();
      },
    );
  }

  // Call when a chat screen closes
  void closeChat() {
    _messagesSub?.cancel();
    _messagesSub = null;
    _openOtherUserId = null;
    _messages = [];
  }

  // Send a message in the open chat
  Future<void> sendMessage(String text) async {
    if (text.trim().isEmpty || _openOtherUserId == null) return;
    try {
      await _chatService.sendMessage(
        currentUid: currentUid,
        otherUserId: _openOtherUserId!,
        text: text,
      );
    } catch (e) {
      _errorMessage = 'Message not sent.';
      notifyListeners();
    }
  }

  // Is this message mine? (for left/right bubble)
  bool isMine(MessageModel message) => message.senderId == currentUid;

  // ---------- Logout ----------

  void clear() {
    _chatsSub?.cancel();
    _messagesSub?.cancel();
    _chatsSub = null;
    _messagesSub = null;
    _chats = [];
    _messages = [];
    _openOtherUserId = null;
    _errorMessage = null;
    notifyListeners();
  }

  @override
  void dispose() {
    _chatsSub?.cancel();
    _messagesSub?.cancel();
    super.dispose();
  }
}