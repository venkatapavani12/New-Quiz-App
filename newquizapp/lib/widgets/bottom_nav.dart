import 'package:flutter/material.dart';
import '../routes.dart';

class AppBottomNav extends StatelessWidget {
  const AppBottomNav({super.key});

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
        BottomNavigationBarItem(
          icon: Icon(Icons.leaderboard),
          label: 'Leaderboard',
        ),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Settings'),
      ],
      onTap: (i) {
        switch (i) {
          case 0:
            Navigator.pushReplacementNamed(context, Routes.home);
            break;
          case 1:
            Navigator.pushNamed(context, Routes.leaderboard);
            break;
          case 2:
            Navigator.pushNamed(context, Routes.profile);
            break;
          case 3:
            Navigator.pushNamed(context, Routes.settingsRoute);
            break;
        }
      },
    );
  }
}
