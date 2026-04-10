import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:pinzoup/Routing/rout_names.dart';
import 'package:pinzoup/Routing/rout_paths.dart';
import 'package:pinzoup/data/controllers/todo/addtasks_controllers.dart';
import 'package:pinzoup/view/todo/add_project.dart';
import 'package:pinzoup/view/todo/add_tasks.dart';
import 'package:pinzoup/view/dashboard.dart';
import 'package:pinzoup/view/auth/forgot_page.dart';
import 'package:pinzoup/view/auth/login_page.dart';
import 'package:pinzoup/view/edit_profile.dart';
import 'package:pinzoup/view/navigation_bar.dart';
import 'package:pinzoup/view/profile_page.dart';
import 'package:pinzoup/view/projects.dart';
import 'package:pinzoup/view/auth/singnup_Page.dart';
import 'package:pinzoup/view/auth/splash_page.dart';
import 'package:pinzoup/view/tasks_page.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: RoutPaths.splash,

  routes: [
    // Projects page route
    GoRoute(
      name: RoutNames.projects,
      path: RoutPaths.projects,
      builder: (context, state) => Projects(),
    ),

    // Tasks page route with path parameter
    GoRoute(
      name: RoutNames.tasks,
      path: '${RoutPaths.tasks}/:projectId',
      builder: (context, state) {
        final projectId = state.pathParameters['projectId']!;
        return TasksPage(projectId: projectId);
      },
    ),

    // AddTasks page route with path parameter
    GoRoute(
      name: RoutNames.addtasks,
      path: '${RoutPaths.addtasks}/:projectId',
      builder: (context, state) {
        final projectId = state.pathParameters['projectId']!;
        return AddTasks(projectId: projectId);
      },
    ),

    GoRoute(
      name: RoutNames.addproject,
      path: RoutPaths.addproject,
      builder: (context, state) => AddProjects(),
    ),

    GoRoute(
      name: RoutNames.editprofile,
      path: RoutPaths.editprofile,
      builder: (context, state) => EditProfile(),
    ),

    GoRoute(
      name: RoutNames.bottemnav,
      path: RoutPaths.bottomnav,
      builder: (context, state) => navigationbar(),
    ),

    // GoRoute(
    //   name: RoutNames.projects,
    //   path: RoutPaths.projects,
    //   builder: (context, state) => Projects(),
    // ),
    GoRoute(
      name: RoutNames.dashboard,
      path: RoutPaths.dashboard,
      builder: (context, state) => Dashboard(),
    ),

    GoRoute(
      name: RoutNames.splash,
      path: RoutPaths.splash,
      builder: (context, state) => SplashPage(),
    ),
    GoRoute(
      name: RoutNames.signup,
      path: RoutPaths.signup,
      builder: (context, state) => SingnupPage(),
    ),
    GoRoute(
      name: RoutNames.login,
      path: RoutPaths.login,
      builder: (context, state) => LoginPage(),
    ),
    GoRoute(
      name: RoutNames.forgot,
      path: RoutPaths.forgot,
      builder: (context, state) => ForgotPage(),
    ),
    GoRoute(
      name: RoutNames.profile,
      path: RoutPaths.profile,
      builder: (context, state) => ProfilePage(),
    ),
  ],
);
