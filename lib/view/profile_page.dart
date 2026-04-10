import 'package:flutter/material.dart';
import 'package:pinzoup/Widgets/tiles.dart';
import 'package:pinzoup/data/services/auth_service.dart';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:pinzoup/Widgets/tiles.dart';
import 'package:pinzoup/data/services/auth_service.dart';
import 'package:pinzoup/Routing/rout_names.dart';

class ProfilePage extends StatelessWidget {
  ProfilePage({super.key});

  final AuthService _authService = AuthService();

  @override
  Widget build(BuildContext context) {
    final user = _authService.currentUser;

    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Column(
                  children: [
                    Container(
                      height: 80,
                      width: 80,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(75),
                        border: Border.all(width: 1.5, color: Colors.white),
                        image: const DecorationImage(
                          image: AssetImage("lib/Assets/images/images.png"),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      user?.displayName ?? "NA",
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                        color: Color.fromRGBO(92, 94, 100, 1),
                      ),
                    ),
                    Text(
                      user?.email ?? 'No email',
                      style: const TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 10,
                        color: Color.fromRGBO(180, 180, 180, 1),
                      ),
                    ),
                  ],
                ),
              ),
              menutile(
                () {
                  context.pushNamed(RoutNames.editprofile);
                },
                Icons.person,
                "Edit Profile",
              ),
              const SizedBox(height: 15),
              const Text(
                "Others",
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 12,
                  color: Color.fromRGBO(117, 117, 117, 1),
                ),
              ),
              menutile(() {}, Icons.help, "Help and support"),
              const SizedBox(height: 10),
              menutile(() {}, Icons.star, "Rate us on play store"),
              const SizedBox(height: 10),
              menutile(() {}, Icons.share_sharp, "Share App"),
              const SizedBox(height: 10),
              menutile(
                () {
                  showDialog(
                    context: context,
                    builder: (context) {
                      return AlertDialog(
                        title: Text("Logout"),
                        content: Text("Do you really want logout"),
                        actions: [
                          ElevatedButton(
                            onPressed: () {
                              context.goNamed(RoutNames.profile);
                            },
                            child: Text("No"),
                          ),
                          ElevatedButton(
                            onPressed: () async {
                              await _authService.logout();

                              context.goNamed(RoutNames.login);
                            },
                            child: Text("Yes"),
                          ),
                        ],
                      );
                    },
                  );
                },
                Icons.logout,
                "Logout",
              ),
            ],
          ),
        ),
      ),
    );
  }
}
