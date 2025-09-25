import 'package:flutter/material.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:my_app/screens/welcom_screens.dart';
 
class NavbarScreen extends StatefulWidget {
  const NavbarScreen({super.key});
 
  @override
  State<NavbarScreen> createState() => _NavbarScreenState();
}
 
class _NavbarScreenState extends State<NavbarScreen> {
  int _selectedIndex = 0;
  final _page = [
    const WelcomeScreen(),
    const Text("Notifications"),
    const Text("Search"),
    const Text("Profile"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: _page[_selectedIndex]),
      backgroundColor: const Color.fromARGB(255, 238, 190, 222),
      bottomNavigationBar: CurvedNavigationBar(
        backgroundColor: Colors.transparent,
        color: const Color.fromARGB(255, 232, 71, 238),
        animationDuration: const Duration(milliseconds: 400),
        animationCurve: Curves.easeInOut,
        height: 65.0,
        buttonBackgroundColor: const Color.fromARGB(255, 250, 240, 247),
        items: const [
          Icon(Icons.home, size: 30),
          Icon(Icons.notifications, size: 30),
          Icon(Icons.search, size: 30),
          Icon(Icons.person, size: 30),
        ],
        onTap: (int index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }
}