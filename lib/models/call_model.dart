import 'package:cloud_firestore/cloud_firestore.dart';

class CallModel {
  final String id;
  final String callerId;
  final String receiverId;
  final List<String> participants;
  final String type; // 'voice' or 'video'
  final DateTime? timestamp;

  CallModel({
    required this.id,
    required this.callerId,
    required this.receiverId,
    required this.participants,
    required this.type,
    this.timestamp,
  });

  bool get isVideo => type == 'video';

  // Did I make this call?
  bool isOutgoing(String currentUid) => callerId == currentUid;

  // The other person in this call
  String otherUserId(String currentUid) =>
      callerId == currentUid ? receiverId : callerId;

  factory CallModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>? ?? {};
    return CallModel(
      id: doc.id,
      callerId: data['callerId'] ?? '',
      receiverId: data['receiverId'] ?? '',
      participants: List<String>.from(data['participants'] ?? []),
      type: data['type'] ?? 'voice',
      timestamp: (data['timestamp'] as Timestamp?)?.toDate(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'callerId': callerId,
      'receiverId': receiverId,
      'participants': participants,
      'type': type,
      'timestamp': FieldValue.serverTimestamp(),
    };
  }
}