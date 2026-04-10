import 'package:cloud_firestore/cloud_firestore.dart';

class DashboardService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Count total projects for a user
  Stream<int> projectCount(String uid) {
    return _firestore
        .collection('users')
        .doc(uid)
        .collection('projects')
        .snapshots()
        .map((snapshot) => snapshot.docs.length);
  }

  // Count total tasks for a user
  Stream<int> taskCount(String uid) {
    return _firestore
        .collection('users')
        .doc(uid)
        .collection('projects')
        .snapshots()
        .asyncMap((projectsSnapshot) async {
      int totalTasks = 0;
      for (var projectDoc in projectsSnapshot.docs) {
        var tasksSnapshot = await _firestore
            .collection('users')
            .doc(uid)
            .collection('projects')
            .doc(projectDoc.id)
            .collection('tasks')
            .get();
        totalTasks += tasksSnapshot.docs.length;
      }
      return totalTasks;
    }).asBroadcastStream();
  }

  // Count completed tasks
  Stream<int> completedTaskCount(String uid) {
    return _firestore
        .collection('users')
        .doc(uid)
        .collection('projects')
        .snapshots()
        .asyncMap((projectsSnapshot) async {
      int completed = 0;
      for (var projectDoc in projectsSnapshot.docs) {
        var tasksSnapshot = await _firestore
            .collection('users')
            .doc(uid)
            .collection('projects')
            .doc(projectDoc.id)
            .collection('tasks')
            .where('isComplete', isEqualTo: true)
            .get();
        completed += tasksSnapshot.docs.length;
      }
      return completed;
    }).asBroadcastStream();
  }
}