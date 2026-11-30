import 'package:flutter/material.dart';

// Import semua halaman (screens)
import 'screens/home_screen.dart';
import 'screens/skrining_screen.dart';
import 'screens/psikolog_screen.dart';
import 'screens/profile_screen.dart'; // <-- TAMBAHAN BARU

void main() {
  runApp(const MindCareApp());
}

class MindCareApp extends StatelessWidget {
  const MindCareApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MindCare',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF5B85E8),
        scaffoldBackgroundColor: const Color(0xFFF3F6FF),
      ),
      home: const MainNavigation(),
    );
  }
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;
  
  // Daftar halaman yang dibuka lewat Bottom Navigation
  final List<Widget> _pages = [
    const HomeScreen(),
    const SkriningScreen(),
    const ProfileScreen(), // <-- UDAH DIGANTI JADI PROFILE SCREEN
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: _pages[_currentIndex],
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(30),
          child: BottomNavigationBar(
            currentIndex: _currentIndex,
            onTap: (index) => setState(() => _currentIndex = index),
            backgroundColor: Colors.white.withOpacity(0.9),
            elevation: 0,
            selectedItemColor: const Color(0xFF5B85E8),
            unselectedItemColor: Colors.grey,
            type: BottomNavigationBarType.fixed,
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.home_rounded), label: 'Beranda'),
              BottomNavigationBarItem(icon: Icon(Icons.assignment_rounded), label: 'Skrining'),
              BottomNavigationBarItem(icon: Icon(Icons.person_rounded), label: 'Profil'),
            ],
          ),
        ),
      ),
    );
  }
}