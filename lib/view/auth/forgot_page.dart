import 'package:flutter/material.dart';
import 'package:pinzoup/Widgets/buttons.dart';
import 'package:pinzoup/Widgets/text_field.dart';
import 'package:pinzoup/data/controllers/forgot_controller.dart';

class ForgotPage extends StatefulWidget {
  ForgotPage({super.key});

  @override
  State<ForgotPage> createState() => _SingnupPageState();
}



class _SingnupPageState extends State<ForgotPage> {
 ForgotController forgotCtr = ForgotController();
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
                      "Forgot Password ",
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
                key: forgotCtr.formKey,
                child: Column(
                  children: [
                    Textfield(forgotCtr.emailctr, "Email"),
                    SizedBox(height: 15),
                  ],
                ),
              ),

              SizedBox(height: 30),
              Textbutton(
                height: 48,
                width: 360,
                Bradius: 6,
                Ccolor: Color(0xFF007DFF),
                text: "Forgot",
                fontWeight: FontWeight.w600,
                fontSize: 12,
                fcolor: Colors.white,
                Bcolor: Colors.white,
                onPressed: () {
                  forgotCtr.submit(context);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
