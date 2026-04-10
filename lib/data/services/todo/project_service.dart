import 'package:cloud_firestore/cloud_firestore.dart';

class ProjectService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> _projectRef(String uid) {
    return _firestore.collection('users').doc(uid).collection('projects');
  }

  // CREATE PROJECT
  Future<void> createProject({
    required String uid,
    required String title,
    required String domain,
  }) async{
    await _projectRef(uid).add({
      'title': title,
      'domain': domain,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  // READ PROJECTS
  Stream<QuerySnapshot<Map<String, dynamic>>> getProjects(String uid) {
    return _projectRef(uid)
        .orderBy('createdAt', descending: true)
        .snapshots();
  }

  // UPDATE PROJECT
  Future<void> updateProject({
    required String uid,
    required String projectId,
    required String title,
    required String domain,
  }) async {
    await _projectRef(uid).doc(projectId).update({
      'title': title,
      'domain': domain,
    });
  }
   // DELETE PROJECT
  Future<void> deleteProject({
    required String uid,
    required String projectId,
  }) async {
    await _projectRef(uid).doc(projectId).delete();
  }
}