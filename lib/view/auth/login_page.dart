import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:pinzoup/Routing/rout_names.dart';
import 'package:pinzoup/Widgets/buttons.dart';
import 'package:pinzoup/Widgets/text_field.dart';
import 'package:pinzoup/data/controllers/login_controller.dart';

class LoginPage extends StatefulWidget {
  LoginPage({super.key});

  @override
  State<LoginPage> createState() => _SingnupPageState();
}

class _SingnupPageState extends State<LoginPage> {
  LoginController loginCtrl = LoginController();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: const Color.fromARGB(255, 250, 242, 242),
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Center(
                child: Column(
                  children: [
                    Text(
                      "Login ",
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 18,
                        color: Color.fromRGBO(82, 82, 82, 1),
                      ),
                    ),
                    Text(
                      "Help you manage your inventory in offline App. ",
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 12,
                        color: Color.fromRGBO(180, 180, 180, 1),
                      ),
                    ),
                    Text(
                      "Help yomanage your",
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 12,
                        color: Color.fromRGBO(180, 180, 180, 1),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 5),

              Form(
                key: loginCtrl.formKey,
                child: Column(
                  children: [
                    Textfield(loginCtrl.emailctr, "Email"),
                    SizedBox(height: 15),
                    Textfield(loginCtrl.passctr, "Pasword",),
                  ],
                ),
              ),

              SizedBox(height: 30),
              Textbutton(
  height: 48,
  width: 360,
  Bradius: 6,
  Ccolor: Color(0xFF007DFF),
  text: loginCtrl.isLoading ? "Loading..." : "Login",
  fontWeight: FontWeight.w600,
  fontSize: 12,
  fcolor: Colors.white,
  Bcolor: Colors.white,
  onPressed: () async {
    setState(() {
      loginCtrl.isLoading = true;
    });

    await loginCtrl.submit(context);

    if (!mounted) return;

    setState(() {
      loginCtrl.isLoading = false;
    });
  },
),
              
              SizedBox(height: 15),
              Textbutton(
                height: 48,
                width: 360,
                Bradius: 6,
                Ccolor: Color(0xFF007DFF),
                text: "forgot",
                fontWeight: FontWeight.w600,
                fontSize: 12,
                fcolor: Colors.white,
                Bcolor: Colors.white,
                onPressed: () {
                  context.goNamed(RoutNames.forgot);
                },
              ),
              SizedBox(height: 15),
              Textbutton(
                height: 48,
                width: 360,
                Bradius: 6,
                Ccolor: Color(0xFF007DFF),
                text: "signup",
                fontWeight: FontWeight.w600,
                fontSize: 12,
                fcolor: Colors.white,
                Bcolor: Colors.white,
                onPressed: () {
                  context.goNamed(RoutNames.signup);
                },
              ),
              SizedBox(height: 15),
              Textbutton(
                height: 48,
                width: 360,
                Bradius: 6,
                Ccolor: Color(0xFF007DFF),
                text: "Sign in with Google",
                fontWeight: FontWeight.w600,
                fontSize: 12,
                fcolor: Colors.white,
                Bcolor: Colors.white,
                onPressed: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}
