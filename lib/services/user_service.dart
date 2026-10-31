import 'package:cloud_firestore/cloud_firestore.dart';
import '../constants/firebase_collections.dart';
import '../models/user_model.dart';

class UserService {
  final CollectionReference _users =
      FirebaseFirestore.instance.collection(FirebaseCollections.users);

  // Save profile (Complete Your Profile screen)
  Future<void> saveProfile({
    required String uid,
    required String name,
    required String username,
    required String bio,
    required String email,
  }) async {
    await _users.doc(uid).set({
      'name': name,
      'username': username,
      'bio': bio,
      'email': email,
      'createdAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  // Save interests (Select Interests screen)
  Future<void> saveInterests(String uid, List<String> interests) async {
    await _users.doc(uid).set({
      'interests': interests,
    }, SetOptions(merge: true));
  }

  // Online / offline status
  Future<void> updateOnlineStatus(String uid, bool isOnline) async {
    await _users.doc(uid).set({
      'isOnline': isOnline,
      'lastSeen': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  // Get one user once
  Future<UserModel?> getUser(String uid) async {
    final doc = await _users.doc(uid).get();
    if (!doc.exists) return null;
    return UserModel.fromFirestore(doc);
  }

  // Live updates of one user (for chat header, profile tab)
  Stream<UserModel?> userStream(String uid) {
    return _users.doc(uid).snapshots().map(
          (doc) => doc.exists ? UserModel.fromFirestore(doc) : null,
        );
  }

  // All users except me (Discover + New Chat screens)
  Stream<List<UserModel>> allUsersExcept(String currentUid) {
    return _users.snapshots().map(
          (snapshot) => snapshot.docs
              .where((doc) => doc.id != currentUid)
              .map((doc) => UserModel.fromFirestore(doc))
              .toList(),
        );
  }
}