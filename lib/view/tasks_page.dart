
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:pinzoup/Routing/rout_names.dart';
import 'package:pinzoup/Widgets/buttons.dart';
import 'package:pinzoup/data/services/auth_service.dart';
import 'package:pinzoup/data/services/todo/task_service.dart';

class TasksPage extends StatelessWidget {
  final String projectId;

  TasksPage({super.key, required this.projectId});

  final TaskService _taskService = TaskService();
  final AuthService _authService = AuthService();

  @override
  Widget build(BuildContext context) {
    final user = _authService.currentUser;

    if (user == null) {
      return const Scaffold(
        body: Center(child: Text("Please login first")),
      );
    }

    return SafeArea(
      child: Scaffold(
        body: Column(
          children: [
            Center(
              child: Container(
                height: 33,
                width: 360,
                decoration: BoxDecoration(
                  color: const Color.fromRGBO(0, 122, 255, 0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(7),
                  child: Row(
                    children: [
                      const Text(
                        "Tasks",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                          color: Color.fromRGBO(0, 125, 255, 1),
                        ),
                      ),
                      const Spacer(),
                      Textbutton(
                        height: 18,
                        width: 56,
                        Ccolor: Colors.blue,
                        text: "Add New",
                        fontSize: 7,
                        fontWeight: FontWeight.w500,
                        fcolor: Colors.white,
                        Bcolor: const Color.fromRGBO(0, 122, 255, 0.1),
                        Bradius: 16,
                       onPressed: () {
  context.pushNamed(
    RoutNames.addtasks,
    pathParameters: {'projectId': projectId}, // <-- pathParameters
  );
},
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 10),

            Expanded(
              child: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
                stream: _taskService.getTasks(
                  uid: user.uid,
                  projectId: projectId,
                ),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }

                  final tasks = snapshot.data!.docs;

                  if (tasks.isEmpty) {
                    return const Center(
                      child: Text("No tasks yet"),
                    );
                  }

                  return ListView.separated(
                    itemCount: tasks.length,
                    separatorBuilder: (_, __) => const Divider(),
                    itemBuilder: (context, index) {
                      final task = tasks[index].data();

                      return CheckboxListTile(
                        value: task['isComplete'] ?? false,
                        title: Text(task['title'] ?? ''),
                        subtitle: Text(task['description'] ?? ''),
                        onChanged: (value) {
                          _taskService.toggleTaskComplete(
                            uid: user.uid,
                            projectId: projectId,
                            taskId: tasks[index].id,
                            isComplete: value ?? false,
                          );
                        },
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}