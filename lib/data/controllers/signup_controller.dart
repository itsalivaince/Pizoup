import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:pinzoup/Routing/rout_names.dart';

// class SignupController {
//   TextEditingController fnamectr = .new();
//   TextEditingController phonectr = .new();
//   TextEditingController emailctr = .new();
//   TextEditingController passctr = .new();
//   //
//   final formKey = GlobalKey<FormState>();

//   void submit(BuildContext context) {
//     debugPrint("Submited call");

//     if (formKey.currentState!.validate()) {
//       debugPrint(fnamectr.text);
//       debugPrint(phonectr.text);
//       debugPrint(emailctr.text);
//       debugPrint(passctr.text);

//       context.pushNamed(RoutNames.login);
//     } else {
//       debugPrint("error");
//     }
//   }
// }

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:pinzoup/Routing/rout_names.dart';
import '../services/auth_service.dart';
import '../services/user_service.dart';

class SignupController {
  final TextEditingController fnamectr = TextEditingController();
  final TextEditingController phonectr = TextEditingController();
  final TextEditingController emailctr = TextEditingController();
  final TextEditingController passctr = TextEditingController();

  final formKey = GlobalKey<FormState>();

  final AuthService _authService = AuthService();
  final UserService _userService = UserService();

  Future<void> submit(BuildContext context) async {
    debugPrint("Signup submit called");

    if (!formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill all fields correctly')),
      );
      return;
    }

    try {
      final credential = await _authService.signUp(
        email: emailctr.text.trim(),
        password: passctr.text.trim(),
      );

      await _userService.createUser(
        uid: credential.user!.uid,
        name: fnamectr.text.trim(),
        email: emailctr.text.trim(),
      );

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Account created successfully')),
      );

      context.goNamed(RoutNames.login);
    } catch (e) {
            debugPrint("error: $e");

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }
}

