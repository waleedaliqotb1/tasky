import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:tasky/features/tasks/complete.dart';
import 'package:tasky/features/home/home_screen.dart';
import 'package:tasky/features/profile/profile.dart';
import 'package:tasky/features/tasks/task_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

List<Widget> _screens = [Home(), TodoScreen(), Complete(), Profile()];
int _currentScreen = 0;

class _MainScreenState extends State<MainScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        onTap: (index) {
          setState(() {
            _currentScreen = index;
          });
        },
        currentIndex: _currentScreen,

        items: [
          BottomNavigationBarItem(
            icon: _SvgPicture(context, "assets/icons/home.svg", 0),

            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: _SvgPicture(context, "assets/icons/todo.svg", 1),

            label: "To Do",
          ),
          BottomNavigationBarItem(
            icon: _SvgPicture(context, "assets/icons/complete.svg", 2),

            label: "Completed",
          ),
          BottomNavigationBarItem(
            icon: _SvgPicture(context, "assets/icons/profile.svg", 3),
            label: "Profile",
          ),
        ],
      ),
      body: _screens[_currentScreen],
    );
  }
}

SvgPicture _SvgPicture(BuildContext context, String path, int index) {
  final theme = Theme.of(context).bottomNavigationBarTheme;
  return SvgPicture.asset(
    path,
    colorFilter: ColorFilter.mode(
      _currentScreen == index
          ? theme.selectedItemColor!
          : theme.unselectedItemColor!,
      BlendMode.srcIn,
    ),
  );
}
