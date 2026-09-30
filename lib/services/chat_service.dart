import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/chat_model.dart';
import '../models/message_model.dart';

class ChatService {
  final CollectionReference _chats =
      FirebaseFirestore.instance.collection('chats');

  // Same chatId for both users (sorted UIDs joined with _)
  String getChatId(String uid1, String uid2) {
    final ids = [uid1, uid2]..sort();
    return ids.join('_');
  }

  // Send a message and update the chat's last message
  Future<void> sendMessage({
    required String currentUid,
    required String otherUserId,
    required String text,
  }) async {
    final chatId = getChatId(currentUid, otherUserId);
    final chatRef = _chats.doc(chatId);

    final message = MessageModel(
      id: '',
      senderId: currentUid,
      text: text.trim(),
    );

    await chatRef.collection('messages').add(message.toMap());

    await chatRef.set({
      'participants': [currentUid, otherUserId]..sort(),
      'lastMessage': text.trim(),
      'lastMessageTime': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  // Live messages of one chat (newest first)
  Stream<List<MessageModel>> messagesStream(String chatId) {
    return _chats
        .doc(chatId)
        .collection('messages')
        .orderBy('timestamp', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => MessageModel.fromFirestore(doc))
            .toList());
  }

  // Live list of my chats (latest on top)
  Stream<List<ChatModel>> chatsStream(String currentUid) {
    return _chats
        .where('participants', arrayContains: currentUid)
        .orderBy('lastMessageTime', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => ChatModel.fromFirestore(doc))
            .toList());
  }
}