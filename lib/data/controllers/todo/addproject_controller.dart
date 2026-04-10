import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:pinzoup/Routing/rout_names.dart';
import 'package:pinzoup/data/services/auth_service.dart';
import 'package:pinzoup/data/services/todo/project_service.dart';

class AddprojectController {
  final TextEditingController ptitlectr = TextEditingController();
  final TextEditingController domainctr = TextEditingController();

  final formKey = GlobalKey<FormState>();

 ProjectService _projectService = ProjectService();
  final AuthService _authService = AuthService();

   Future<void> submit(BuildContext context) async {
    debugPrint("Project submit called");

    if (!formKey.currentState!.validate()) {
      debugPrint("Validation error");
      return;
    }

    final user = _authService.currentUser;

    if (user == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please login first')),
      );
      return;
    }

     try {
      await _projectService.createProject(
        uid: user.uid,
        title: ptitlectr.text.trim(),
        domain: domainctr.text.trim(),
      );

      ptitlectr.clear();
      domainctr.clear();

      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Project created successfully')),
      );

       context.goNamed(RoutNames.bottemnav);
    } catch (e) {
      debugPrint("error: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString())),
      );
    }
  }
}