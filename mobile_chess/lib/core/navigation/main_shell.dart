import 'package:flutter/material.dart';
import 'package:mobile_chess/core/navigation/app_navigation_bar.dart';
import 'package:mobile_chess/features/friends/presentation/pages/friends_page.dart';
import 'package:mobile_chess/features/home/presentation/pages/home_page.dart';
import 'package:mobile_chess/features/profile/presentation/pages/profile_page.dart';
import 'package:mobile_chess/features/puzzles/presentation/pages/puzzles_page.dart';
import 'package:mobile_chess/features/settings/presentation/pages/settings_page.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  static const _pages = [
    HomePage(),
    PuzzlesPage(),
    FriendsPage(),
    ProfilePage(),
    SettingsPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _index, children: _pages),
      bottomNavigationBar: AppNavagationBar(
        currentIndex: _index,
        onTap: (index) => setState(() => _index = index),
      ),
    );
  }
}
