import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:pinzoup/Routing/rout_names.dart';
import 'package:pinzoup/data/services/auth_service.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  final AuthService _authService = AuthService();

  @override
  void initState() {
    super.initState();
    _checkLogin();
  }

  Future<void> _checkLogin() async {
    await Future.delayed(const Duration(seconds: 3));

    final user = _authService.currentUser;

    if (!mounted) return;

    if (user != null) {
      context.goNamed(RoutNames.bottemnav);
    } else {
      context.goNamed(RoutNames.login);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Default image placeholder
              Container(
                height: 100,
                width: 100,
                decoration: BoxDecoration(
                  color:  Color(0xFFF5F5F5),
                  borderRadius: BorderRadius.circular(100),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child:  Icon(
                  Icons.image_outlined,
                  size: 50,
                  color: Colors.grey,
                ),
              ),

               SizedBox(height: 20),

              // App name
               Text(
                "Pinzoup",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                  letterSpacing: 1,
                ),
              ),

               SizedBox(height: 8),

               Text(
                "Manage your tasks easily",
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                ),
              ),

               SizedBox(height: 40),

             
            ],
          ),
        ),
      ),
    );
  }
}