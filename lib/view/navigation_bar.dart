import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:pinzoup/view/dashboard.dart';
import 'package:pinzoup/view/profile_page.dart';
import 'package:pinzoup/view/projects.dart';
import 'package:pinzoup/view/tasks_page.dart';

class navigationbar extends StatefulWidget {
  navigationbar({super.key});

  @override
  State<navigationbar> createState() => _navigationbarState();
}

class _navigationbarState extends State<navigationbar> {
  List screens = [Dashboard(), Projects(), ProfilePage()];

  int crruentPageIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[crruentPageIndex],
      floatingActionButton: FloatingActionButton(
        backgroundColor: Color.fromRGBO(97, 62, 234, 1),
        
        shape: CircleBorder(),
       child: SvgPicture.asset("lib/Assets/Images/logo.svg",),
        onPressed: () => setState(() => crruentPageIndex = 1),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: crruentPageIndex,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey.shade400,

        items: [ 
          BottomNavigationBarItem(
            icon: Icon(Icons.home_filled),
            label: "Dashboard",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: "Projects"),
           
          
          // BottomNavigationBarItem(
          //   icon: Icon(Icons.task_alt_sharp),
          //   label: "Tasks",
          // ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
        onTap: (value) {
          setState(() {
            crruentPageIndex = value;
          });
        },
      ),
    );
  }
}
