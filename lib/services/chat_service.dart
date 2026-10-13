import 'package:cloud_firestore/cloud_firestore.dart';
import '../constants/firebase_collections.dart';
import '../models/chat_model.dart';
import '../models/message_model.dart';

class ChatService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  CollectionReference get _chats =>
      _firestore.collection(FirebaseCollections.chats);

  // Same chatId for both users (sorted UIDs joined with _)
  String getChatId(String uid1, String uid2) {
    final ids = [uid1, uid2]..sort();
    return ids.join('_');
  }

  // Send a message and update the chat's last message — both together
  Future<void> sendMessage({
    required String currentUid,
    required String otherUserId,
    required String text,
  }) async {
    final chatId = getChatId(currentUid, otherUserId);
    final chatRef = _chats.doc(chatId);
    final messageRef =
        chatRef.collection(FirebaseCollections.messages).doc();

    final message = MessageModel(
      id: messageRef.id,
      senderId: currentUid,
      text: text.trim(),
    );

    // WriteBatch: both writes succeed together, or both fail together
    final batch = _firestore.batch();

    batch.set(messageRef, message.toMap());

    batch.set(chatRef, {
      'participants': [currentUid, otherUserId]..sort(),
      'lastMessage': text.trim(),
      'lastMessageTime': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));

    await batch.commit();
  }

  // Live messages of one chat (newest first)
  Stream<List<MessageModel>> messagesStream(String chatId) {
    return _chats
        .doc(chatId)
        .collection(FirebaseCollections.messages)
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