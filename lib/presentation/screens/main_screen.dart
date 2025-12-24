import 'package:flutter/material.dart';
import 'package:ibadah_quest/features/dhikr/presentation/screens/tasbeeh_screen.dart';
import 'package:ibadah_quest/features/gamification/presentation/screens/garden_screen.dart';
import 'package:ibadah_quest/features/gamification/presentation/screens/home_screen.dart';
import 'package:ibadah_quest/features/gamification/presentation/screens/profile_screen.dart';
import 'package:ibadah_quest/features/quests/presentation/screens/quest_log_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const HomeScreen(),
    const TasbeehScreen(),
    const QuestLogScreen(),
    const GardenScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.black.withOpacity(0.8),
        selectedItemColor: Colors.amber,
        unselectedItemColor: Colors.white60,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
              icon: Icon(Icons.fingerprint), label: 'Tasbeeh'),
          BottomNavigationBarItem(icon: Icon(Icons.list_alt), label: 'Quests'),
          BottomNavigationBarItem(icon: Icon(Icons.eco), label: 'Garden'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
