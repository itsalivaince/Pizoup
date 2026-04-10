import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:pinzoup/Routing/app_routs.dart';
import 'package:pinzoup/firebase_options.dart';
import 'package:pinzoup/view/auth/forgot_page.dart';
import 'package:pinzoup/view/auth/login_page.dart';
import 'package:pinzoup/view/profile_page.dart';
import 'package:pinzoup/view/auth/singnup_Page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  debugPrint("Firebase connected.");

  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
     debugShowCheckedModeBanner: false,
      title: 'Pinzoup',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      routerConfig: appRouter,

      //home: SingnupPage(),
      //home: LoginPage(),
      //home: ForgotPage(),
      //home: ProfilePage(),
    );
  }
}
