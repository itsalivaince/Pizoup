import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:pinzoup/Routing/rout_names.dart';
import 'package:pinzoup/Widgets/buttons.dart';
import 'package:pinzoup/data/services/auth_service.dart';
import 'package:pinzoup/data/services/todo/project_service.dart';

class Projects extends StatelessWidget {
  Projects({super.key});

  final ProjectService _projectService = ProjectService();
  final AuthService _authService = AuthService();

  @override
  Widget build(BuildContext context) {
    final user = _authService.currentUser;

    if (user == null) {
      return const Scaffold(body: Center(child: Text("Please login first")));
    }

    return SafeArea(
      child: Scaffold(
        backgroundColor: const Color(0xFFFFFAF2),
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Center(
                child: Container(
                  height: 33,
                  width: 360,
                  decoration: BoxDecoration(
                    color: const Color.fromRGBO(0, 122, 255, 0.1),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(7),
                    child: Row(
                      children: [
                        const Text(
                          "Projects",
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 12,
                            color: Color.fromRGBO(0, 125, 255, 1),
                          ),
                        ),
                        const Spacer(),
                        Textbutton(
                          height: 18,
                          width: 56,
                          Ccolor: Colors.blue,
                          text: "Add New",
                          fontSize: 7,
                          fontWeight: FontWeight.w500,
                          fcolor: Colors.white,
                          Bcolor: const Color.fromRGBO(0, 122, 255, 0.1),
                          Bradius: 16,
                          onPressed: () =>
                              context.pushNamed(RoutNames.addproject),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 10),

              Expanded(
                child: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
                  stream: _projectService.getProjects(user.uid),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                      return const Center(child: Text("No projects found"));
                    }

                    final projects = snapshot.data!.docs;

                    return ListView.separated(
                      itemCount: projects.length,
                      separatorBuilder: (_, __) => const Divider(),
                      itemBuilder: (context, index) {
                        final project = projects[index].data();

                        return ListTile(
                          title: Text(project['title'] ?? ''),
                          subtitle: Text(project['domain'] ?? ''),
                          trailing: const Icon(
                            Icons.arrow_forward_ios,
                            size: 16,
                          ),
                          onTap: () {
                            context.pushNamed(
                              RoutNames.tasks,
                              pathParameters: {
                                'projectId': projects[index].id,
                              }, // <-- use pathParameters
                            );
                          },
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
