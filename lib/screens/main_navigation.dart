import 'package:flutter/material.dart';

import 'home_screen.dart';
import 'tasks_screen.dart';
import 'add_task_screen.dart';
import 'profile_screen.dart';

class MainNavigation
    extends StatefulWidget {
  const MainNavigation({
    super.key,
  });

  @override
  State<MainNavigation> createState() =>
      _MainNavigationState();
}

class _MainNavigationState
    extends State<MainNavigation> {
  int selectedIndex = 0;

  final screens = [
    const HomeScreen(),
    const TasksScreen(),
    const AddTaskScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[selectedIndex],

      bottomNavigationBar:
          NavigationBar(
        selectedIndex:
            selectedIndex,

        onDestinationSelected:
            (value) {
          setState(() {
            selectedIndex = value;
          });
        },

      destinations: const [
  NavigationDestination(
    icon: Icon(Icons.home_outlined),
    selectedIcon: Icon(Icons.home),
    label: "Home",
  ),

  NavigationDestination(
    icon: Icon(Icons.list_alt),
    selectedIcon: Icon(Icons.list),
    label: "Tasks",
  ),

  NavigationDestination(
    icon: Icon(Icons.add_circle_outline),
    selectedIcon: Icon(Icons.add_circle),
    label: "Add",
  ),

  NavigationDestination(
    icon: Icon(Icons.person_outline),
    selectedIcon: Icon(Icons.person),
    label: "Profile",
  ),
],
      ),
    );
  }
}