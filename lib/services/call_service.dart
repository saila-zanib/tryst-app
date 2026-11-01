import 'package:cloud_firestore/cloud_firestore.dart';
import '../constants/firebase_collections.dart';
import '../models/call_model.dart';

class CallService {
  final CollectionReference _calls =
      FirebaseFirestore.instance.collection(FirebaseCollections.calls);

  // Save a call record (when someone taps Audio / Video Call)
  Future<void> logCall({
    required String callerId,
    required String receiverId,
    required bool isVideo,
  }) async {
    final call = CallModel(
      id: '',
      callerId: callerId,
      receiverId: receiverId,
      participants: [callerId, receiverId],
      type: isVideo ? 'video' : 'voice',
    );
    await _calls.add(call.toMap());
  }

  // Live list of my calls (newest first)
  Stream<List<CallModel>> callsStream(String currentUid) {
    return _calls
        .where('participants', arrayContains: currentUid)
        .orderBy('timestamp', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => CallModel.fromFirestore(doc))
            .toList());
  }
}