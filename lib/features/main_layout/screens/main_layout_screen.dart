import 'package:flutter/material.dart';
import 'package:moflyhoon/features/home/screens/home_screen.dart';
import 'package:moflyhoon/features/more/screens/more_screen.dart';
import 'package:moflyhoon/features/quran/screens/quran_list_screen.dart';
import 'package:moflyhoon/features/statistics/screens/statistics_screen.dart';
import 'package:moflyhoon/features/prayer_times/screens/prayer_times_screen.dart';
import 'package:moflyhoon/features/tasbih/screens/tasbih_screen.dart';

class MainLayoutScreen extends StatefulWidget {
  const MainLayoutScreen({super.key});

  @override
  State<MainLayoutScreen> createState() => _MainLayoutScreenState();
}

class _MainLayoutScreenState extends State<MainLayoutScreen> {
  int _selectedIndex = 0;

  List<Widget> get _screens => [
    const HomeScreen(),
    const QuranListScreen(),
    const TasbihScreen(),
    const PrayerTimesScreen(),
    const MoreScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF131B18), // Very dark BG
      body: SafeArea(
        child: IndexedStack(index: _selectedIndex, children: _screens),
      ),
      bottomNavigationBar: Theme(
        data: Theme.of(context).copyWith(canvasColor: const Color(0xFF1E2824)),
        child: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: _onItemTapped,
          selectedItemColor: const Color(0xFF33D176), // Bright Green
          unselectedItemColor: Colors.grey,
          showUnselectedLabels: true,
          type: BottomNavigationBarType.fixed,
          backgroundColor: const Color(0xFF1E2824),
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'الرئيسية'),
            BottomNavigationBarItem(icon: Icon(Icons.menu_book), label: 'القرآن'),
            BottomNavigationBarItem(icon: Icon(Icons.touch_app), label: 'التسبيح'),
            BottomNavigationBarItem(icon: Icon(Icons.access_time), label: 'المواقيت'),
            BottomNavigationBarItem(icon: Icon(Icons.menu), label: 'المزيد'),
          ],
        ),
      ),
    );
  }
}
