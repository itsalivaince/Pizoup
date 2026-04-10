import 'package:cloud_firestore/cloud_firestore.dart';

class UserService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  final String _collection = 'users';

  // CREATE USER
  Future<void> createUser({
    required String uid,
    required String name,
    required String email,
  }) async {
    await _firestore.collection(_collection).doc(uid).set({
      'uid': uid,
      'name': name,
      'email': email,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  // UPDATE USER
  Future<void> updateUser({
  required String uid,
  Map<String, dynamic>? data,
}) async {
  await _firestore.collection(_collection).doc(uid).set(
    data ?? {},
    SetOptions(merge: true),
  );
}
}