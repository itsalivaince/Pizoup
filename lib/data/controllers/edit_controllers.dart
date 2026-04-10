import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:pinzoup/Routing/rout_names.dart';
import 'package:pinzoup/data/services/auth_service.dart';
import 'package:pinzoup/data/services/user_service.dart';

class EditControllers {
  TextEditingController fnamectr = TextEditingController();
  TextEditingController phonectr = TextEditingController();
  TextEditingController emailctr = TextEditingController();
  TextEditingController passctr = TextEditingController();

  final formKey = GlobalKey<FormState>();

  final AuthService _authService = AuthService();
  final UserService _userService = UserService();

  Future<void> submit(BuildContext context) async {
    debugPrint("Submited call");

    if (formKey.currentState!.validate()) {
      debugPrint(fnamectr.text);
      debugPrint(phonectr.text);
      debugPrint(emailctr.text);
      debugPrint(passctr.text);

      try {
        final user = _authService.currentUser;

        if (user == null) {
          debugPrint("ERROR: currentUser is null");
          if (!context.mounted) return;
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Error: User not logged in')),
          );
          return;
        }

        // Update Firestore document
        await _userService.updateUser(
          uid: user.uid,
          data: {
            'name': fnamectr.text,
            'phone': phonectr.text,
            'email': emailctr.text,
          },
        );

        // Update display name in Firebase Auth
        await user.updateDisplayName(fnamectr.text);

        // Update email in Firebase Auth
        await user.verifyBeforeUpdateEmail(emailctr.text);

        // Update password in Firebase Auth
        if (passctr.text.isNotEmpty) {
          await user.updatePassword(passctr.text);
        }

        debugPrint("SUCCESS: Profile updated");

        if (!context.mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Profile updated successfully')),
        );

      } catch (e) {
        debugPrint("ERROR: ${e.toString()}");
        if (!context.mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: ${e.toString()}')),
        );
      }

    } else {
      debugPrint("error");
    }
  }
}