import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:pinzoup/Routing/rout_names.dart';
import 'package:pinzoup/Widgets/buttons.dart';
import 'package:pinzoup/Widgets/text_field.dart';
import 'package:pinzoup/data/controllers/edit_controllers.dart';
import 'package:pinzoup/data/controllers/signup_controller.dart';

class EditProfile extends StatefulWidget {
  EditProfile({super.key});

  @override
  State<EditProfile> createState() => _EditProfileState();
}



class _EditProfileState extends State<EditProfile> {
 EditControllers editCtr = EditControllers();
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: const Color.fromARGB(255, 250, 242, 242),
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Center(
                child: Column(
                  children: [
                    Text(
                      "Edit Profile ",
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
                key: editCtr.formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    
                    SizedBox(height: 10),
                    Textfield(editCtr.fnamectr, "Enter Full Name"),
                    SizedBox(height: 15),
                    Textfield(editCtr.phonectr, "Phone"),
                    SizedBox(height: 15),
                    Textfield(editCtr.emailctr, "Email"),
                    SizedBox(height: 15),

                    Textfield(editCtr.passctr, "Pasword"),
                  ],
                ),
              ),

              SizedBox(height: 30),
              Textbutton(
                height: 48,
                width: 360,
                Bradius: 6,
                Ccolor: Color(0xFF007DFF),
                text: "Update",
                fontWeight: FontWeight.w600,
                fontSize: 12,
                fcolor: Colors.white,
                Bcolor: Colors.white,
                onPressed: () => editCtr.submit(context),
               
              ),
            ],
          ),
        ),
      ),
    );
  }
}
