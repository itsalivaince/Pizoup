import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:pinzoup/Routing/rout_names.dart';
import 'package:pinzoup/data/services/auth_service.dart';
import 'package:pinzoup/data/services/todo/task_service.dart';

class AddtasksControllers {
  final TextEditingController ttitlectr = TextEditingController();
  final TextEditingController descriptionctr = TextEditingController();

  final formKey = GlobalKey<FormState>();

  final TaskService _taskService = TaskService();
  final AuthService _authService = AuthService();

  Future<void> submit(
    BuildContext context,
    String projectId,
  ) async {
    if (!formKey.currentState!.validate()) return;

    final user = _authService.currentUser;
    if (user == null) return;

    await _taskService.createTask(
      uid: user.uid,
      projectId: projectId,
      title: ttitlectr.text.trim(),
      description: descriptionctr.text.trim(),
    );

    if (!context.mounted) return;

    context.goNamed(
      RoutNames.tasks,
      pathParameters: {
        'projectId': projectId,
      },
    );
  }
}