import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart' show GoRouterHelper;
import 'package:pinzoup/data/services/auth_service.dart';
import 'package:pinzoup/data/services/user_service.dart';

import '../../Routing/rout_names.dart';

class LoginController {
  final TextEditingController emailctr = TextEditingController();
  final TextEditingController passctr = TextEditingController();

  final formKey = GlobalKey<FormState>();

  final AuthService _authService = AuthService();
  final UserService _userService = UserService();

  bool isLoading = false;

  Future<void> submit(BuildContext context) async {
    if (!formKey.currentState!.validate()) return;

    try {
      final credential = await _authService.login(
        email: emailctr.text.trim(),
        password: passctr.text.trim(),
      );

      final user = credential.user;

      if (user != null) {
        await _userService.updateUser(
          uid: user.uid,
          data: {
            'email': user.email,
            'lastLogin': DateTime.now().toIso8601String(),
          },
        );

        if (!context.mounted) return;

        context.goNamed(RoutNames.bottemnav);
      }
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }
}

// import 'package:flutter/material.dart';
// import 'package:go_router/go_router.dart' show GoRouterHelper;
// import 'package:pinzoup/data/services/auth_service.dart';
// import 'package:pinzoup/data/services/user_service.dart';

// import '../../Routing/rout_names.dart';

// class LoginController {
//   final TextEditingController emailctr = TextEditingController();
//   final TextEditingController passctr = TextEditingController();

//   final formKey = GlobalKey<FormState>();

//   final AuthService _authService = AuthService();
//   final UserService _userService = UserService();
//   bool isLoading = false;

// Future<void> submit(BuildContext context) async {
//   if (!formKey.currentState!.validate()) return;
//   isLoading = true;
//   try {
//     final credential = await _authService.login(
//       email: emailctr.text.trim(),
//       password: passctr.text.trim(),
//     );

//     final user = credential.user;

//     if (user != null) {
//       await _userService.updateUser(
//         uid: user.uid,
//         data: {
//           'email': user.email,
//           'lastLogin': DateTime.now().toIso8601String(),
//         },
//       );

//       if (!context.mounted) return;
//   isLoading = false;
//       context.goNamed(RoutNames.bottemnav);
//     }
//   } catch (e) {
//       isLoading = false;
//     ScaffoldMessenger.of(
//       context,
//     ).showSnackBar(SnackBar(content: Text(e.toString())));
//   }
// }
//   // Future<void> submit(BuildContext context) async {
//   //   debugPrint("Login submit called");

//   //   if (!formKey.currentState!.validate()) {
//   //     ScaffoldMessenger.of(context).showSnackBar(
//   //       const SnackBar(content: Text('Please fill all fields correctly')),
//   //     );
//   //     return;
//   //   }

//   //   try {
//   //     final credential = await _authService.login(
//   //       email: emailctr.text.trim(),
//   //       password: passctr.text.trim(),
//   //     );

//   //     final user = credential.user;

//   //     if (user != null) {
//   //       // Optional safety profile creation/update on login
//   //       await _userService.updateUser(
//   //         uid: user.uid,
//   //         data: {
//   //           'email': user.email,
//   //           'lastLogin': DateTime.now().toIso8601String(),
//   //         },
//   //       );

//   //       ScaffoldMessenger.of(context).showSnackBar(
//   //         const SnackBar(content: Text('Login successful')),
//   //       );

//   //       context.pushNamed(RoutNames.bottemnav);
//   //     }
//   //   } catch (e) {
//   //     String message = 'Login failed';

//   //     if (e.toString().contains('user-not-found')) {
//   //       message = 'No account found with this email';
//   //     } else if (e.toString().contains('wrong-password') ||
//   //         e.toString().contains('invalid-credential')) {
//   //       message = 'Incorrect password';
//   //     }

//   //     ScaffoldMessenger.of(context).showSnackBar(
//   //       SnackBar(content: Text(message)),
//   //     );
//   //   }
//   // }

// }