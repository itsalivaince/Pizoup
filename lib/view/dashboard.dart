import 'package:flutter/material.dart';
import 'package:pinzoup/Widgets/cards.dart';
import 'package:pinzoup/data/services/auth_service.dart';
import 'package:pinzoup/data/services/todo/dashboard_services.dart';

class Dashboard extends StatelessWidget {
  const Dashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final AuthService _authService = AuthService();
    final DashboardService _dashboardService = DashboardService();
    final user = _authService.currentUser;

    if (user == null) {
      return const Scaffold(body: Center(child: Text("Please login first")));
    }

    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top header card
              Center(
                child: Container(
                  height: 100,
                  width: 360,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                      colors: [Color(0xFF007DFF), Color(0xFF0064CC)],
                    ),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "TODO",
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 28,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: 10),
                        Text(
                          "Easy Project management",
                          style: TextStyle(
                            fontWeight: FontWeight.w400,
                            fontSize: 12,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 8),

              // Row 1: Projects & Tasks
              Row(
                children: [
                  Expanded(
                    child: StreamBuilder<int>(
                      stream: _dashboardService.projectCount(user.uid),
                      builder: (context, snapshot) {
                        final projectCount = snapshot.data ?? 0;
                        return DashboardCard(
                          height: 66,
                          width: double.infinity,
                          radius: 3,
                          text1: "Projects",
                          text2: "$projectCount",
                          color: const Color.fromRGBO(231, 231, 231, 1),
                        );
                      },
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: StreamBuilder<int>(
                      stream: _dashboardService.taskCount(user.uid),
                      builder: (context, snapshot) {
                        final taskCount = snapshot.data ?? 0;
                        return DashboardCard(
                          height: 66,
                          width: double.infinity,
                          radius: 3,
                          text1: "Tasks",
                          text2: "$taskCount",
                          color: const Color.fromRGBO(231, 231, 231, 1),
                        );
                      },
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 10),

              // Row 2: Completed & Pending Tasks
              Row(
                children: [
                  Expanded(
                    child: StreamBuilder<int>(
                      stream: _dashboardService.completedTaskCount(user.uid),
                      builder: (context, snapshot) {
                        final completedCount = snapshot.data ?? 0;
                        return DashboardCard(
                          height: 66,
                          width: double.infinity,
                          radius: 3,
                          text1: "Completed Tasks",
                          text2: "$completedCount",
                          color: const Color.fromRGBO(200, 255, 200, 1),
                        );
                      },
                    ),
                  ),
                  const SizedBox(width: 10),

                  // ✅ Fixed Pending Tasks
                  Expanded(
                    child: StreamBuilder<int>(
                      stream: _dashboardService.taskCount(user.uid),
                      builder: (context, totalSnapshot) {
                        return StreamBuilder<int>(
                          stream: _dashboardService.completedTaskCount(
                            user.uid,
                          ),
                          builder: (context, completedSnapshot) {
                            final totalTasks = totalSnapshot.data ?? 0;
                            final completedTasks = completedSnapshot.data ?? 0;
                            final pendingTasks = totalTasks - completedTasks;

                            return DashboardCard(
                              height: 66,
                              width: double.infinity,
                              radius: 3,
                              text1: "Pending Tasks",
                              text2: "$pendingTasks",
                              color: const Color.fromRGBO(255, 230, 200, 1),
                            );
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
