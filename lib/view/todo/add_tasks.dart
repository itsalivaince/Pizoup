import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:pinzoup/Routing/rout_names.dart';
import 'package:pinzoup/Widgets/buttons.dart';
import 'package:pinzoup/Widgets/text_field.dart';
import 'package:pinzoup/data/controllers/todo/addproject_controller.dart';
import 'package:pinzoup/data/controllers/todo/addtasks_controllers.dart';
import 'package:pinzoup/data/controllers/login_controller.dart';

class AddTasks extends StatefulWidget {
  final String projectId;

  const AddTasks({super.key, required this.projectId});

  @override
  State<AddTasks> createState() => _AddTasksState();
}

class _AddTasksState extends State<AddTasks> {
  AddtasksControllers addtasksCtr = AddtasksControllers();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: const Color.fromARGB(255, 250, 242, 242),
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              // Header
              Center(
                child: Column(
                  children: const [
                    Text(
                      "Add Tasks",
                      style:
                          TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
                    ),
                    SizedBox(height: 5),
                    Text(
                      "Help you manage your tasks in your project.",
                      style: TextStyle(fontSize: 12),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 5),

              Form(
                key: addtasksCtr.formKey,
                child: Column(
                  children: [
                    Textfield(addtasksCtr.ttitlectr, "Tasks Title"),
                    const SizedBox(height: 15),
                    Textfield(addtasksCtr.descriptionctr, "Description"),
                  ],
                ),
              ),

              const SizedBox(height: 30),
              Textbutton(
                height: 48,
                width: 360,
                Bradius: 6,
                Ccolor: const Color(0xFF007DFF),
                text: "Add",
                fontWeight: FontWeight.w600,
                fontSize: 12,
                fcolor: Colors.white,
                Bcolor: Colors.white,
                onPressed: () => addtasksCtr.submit(context, widget.projectId),
              ),
            ],
          ),
        ),
      ),
    );
  }
}