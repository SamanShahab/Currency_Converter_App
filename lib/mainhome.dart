import 'package:currencyapp/currentrate.dart';
import 'package:currencyapp/history.dart';
import 'package:currencyapp/home.dart';
import 'package:currencyapp/login.dart';
import 'package:currencyapp/profile.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';

class Mainhome extends StatefulWidget {
  const Mainhome({super.key});

  @override
  State<Mainhome> createState() => _MainhomeState();
}

class _MainhomeState extends State<Mainhome> {
  var currentindex = 0;

  List<Widget> pages = [
    const Start(),
    HistoryPage(),
    const Currentrate(),
    const ProfileFormPage()
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[currentindex],
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          FirebaseAuth.instance.signOut();
          Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => const Login(),
              ));
          // Add action on FAB tap
        },
        child: const Icon(Icons.logout),
        backgroundColor: Colors.blue[800],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: AnimatedBottomNavigationBar(
        icons: const [
          Icons.home,
          Icons.history,
          Icons.attach_money,
          Icons.people_rounded
        ],
        activeIndex: 0,
        gapLocation: GapLocation.center,
        notchSmoothness: NotchSmoothness.verySmoothEdge,
        leftCornerRadius: 32,
        rightCornerRadius: 32,
        onTap: (index) {
          setState(() {
            currentindex = index;
          });
        },
        activeColor: Colors.blue[800],
        inactiveColor: Colors.blue[300],
        // Other params as needed
      ),
    );
  }
}
