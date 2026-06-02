import 'package:flutter/material.dart';
import 'package:hamro_bazar/dashboard/screen/add_screen.dart';
import 'package:hamro_bazar/dashboard/screen/analytics_screen.dart';
import 'package:hamro_bazar/dashboard/screen/history_screen.dart';
import 'package:hamro_bazar/dashboard/screen/home_page.dart';
import 'package:hamro_bazar/dashboard/screen/profile_screen.dart';

class NavBar extends StatefulWidget {
  const NavBar({super.key});

  @override
  State<NavBar> createState() => _NavBarState();
}

class _NavBarState extends State<NavBar> {
  int currentIndex = 0;

  final List<Widget> pages = [
    const HomePage(),
    const HistoryScreen(),
    const AddExpenseScreen(),
    const AnalyticsScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[currentIndex],

      bottomNavigationBar: NavigationBarTheme(
        data: NavigationBarThemeData(
          backgroundColor: const Color.fromARGB(255, 59, 72, 91),
          labelTextStyle: WidgetStateProperty.all(
            TextStyle(color: Colors.white),
          ),
          indicatorColor: Colors.lightBlue.shade400,
        ),
        child: NavigationBar(
          selectedIndex: currentIndex,
          onDestinationSelected: (index) {
            setState(() {
              currentIndex = index;
            });
          },

          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home, color: Colors.white),
              label: "Home",
              selectedIcon: Icon(Icons.home_filled, size: 30),
            ),

            NavigationDestination(
              icon: Icon(Icons.history, color: Colors.white),
              label: "History",
              selectedIcon: Icon(Icons.history_sharp, size: 30),
            ),

            NavigationDestination(
              icon: Icon(Icons.add, color: Colors.white),
              label: "Add",
              selectedIcon: Icon(Icons.add_box, size: 30),
            ),

            NavigationDestination(
              icon: Icon(Icons.analytics, color: Colors.white),
              label: "Analytics",
              selectedIcon: Icon(Icons.analytics_sharp, size: 30),
            ),

            NavigationDestination(
              icon: Icon(Icons.person, color: Colors.white),
              label: "Profile",
              selectedIcon: Icon(Icons.person_2_sharp, size: 30),
            ),
          ],
        ),
      ),
    );
  }
}
