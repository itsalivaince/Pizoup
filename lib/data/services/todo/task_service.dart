import 'package:cloud_firestore/cloud_firestore.dart';

class TaskService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> _taskRef({
    required String uid,
    required String projectId,
  }) {
    return _firestore
        .collection('users')
        .doc(uid)
        .collection('projects')
        .doc(projectId)
        .collection('tasks');
  }

  // CREATE TASK
  Future<void> createTask({
    required String uid,
    required String projectId,
    required String title,
    required String description,
  }) async {
    await _taskRef(uid: uid, projectId: projectId).add({
      'title': title,
      'description': description,
      'isComplete': false,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  // READ TASKS
  Stream<QuerySnapshot<Map<String, dynamic>>> getTasks({
    required String uid,
    required String projectId,
  }) {
    return _taskRef(uid: uid, projectId: projectId)
        .orderBy('createdAt', descending: true)
        .snapshots();
  }

  // UPDATE TASK
  Future<void> updateTask({
    required String uid,
    required String projectId,
    required String taskId,
    required String title,
    required String description,
  }) async {
    await _taskRef(uid: uid, projectId: projectId).doc(taskId).update({
      'title': title,
      'description': description,
    });
  }

  // TOGGLE COMPLETE
  Future<void> toggleTaskComplete({
    required String uid,
    required String projectId,
    required String taskId,
    required bool isComplete,
  }) async {
    await _taskRef(uid: uid, projectId: projectId).doc(taskId).update({
      'isComplete': isComplete,
    });
  }

  // DELETE TASK
  Future<void> deleteTask({
    required String uid,
    required String projectId,
    required String taskId,
  }) async {
    await _taskRef(uid: uid, projectId: projectId).doc(taskId).delete();
  }
}