import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../Routing/rout_names.dart';
import '../services/auth_service.dart';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../Routing/rout_names.dart';
import '../services/auth_service.dart';

class ForgotController {
  final TextEditingController emailctr = TextEditingController();

  final formKey = GlobalKey<FormState>();

  final AuthService _authService = AuthService();

  Future<void> submit(BuildContext context) async {
    debugPrint("Forgot password submit called");

    if (!formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Enter valid email")),
      );
      return;
    }

    try {
      await _authService.forgotPassword(
        email: emailctr.text.trim(),
      );

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Reset email sent successfully"),
        ),
      );

      context.goNamed(RoutNames.login);
    } catch (e) {
      debugPrint("error: $e");

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Reset failed: $e")),
      );
    }
  }
}