import 'package:flutter/material.dart';
import 'package:moflyhoon/features/home/screens/home_screen.dart';
import 'package:moflyhoon/features/more/screens/more_screen.dart';
// import 'package:moflyhoon/screens/quran_screen.dart'; // Future
// import 'package:moflyhoon/screens/mosque_screen.dart'; // Future

class MainLayoutScreen extends StatefulWidget {
  const MainLayoutScreen({super.key});

  @override
  State<MainLayoutScreen> createState() => _MainLayoutScreenState();
}

class _MainLayoutScreenState extends State<MainLayoutScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const HomeScreen(),
    const Center(
      child: Text("المساجد", style: TextStyle(color: Colors.white)),
    ), // Placeholder
    const Center(
      child: Text("المواقيت", style: TextStyle(color: Colors.white)),
    ), // Placeholder
    const Center(
      child: Text("الاحصائيات", style: TextStyle(color: Colors.white)),
    ), // Placeholder
    const MoreScreen(),
  ];

  void _onItemTapped(int index) {
    if (index == 2) {
      // Open Action Button Logic or middle button if any, usually floating action button handles the middle.
      // For now index 2 is placeholder
    }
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
            BottomNavigationBarItem(icon: Icon(Icons.mosque), label: 'المساجد'),
            BottomNavigationBarItem(
              // Placeholder for FAB space if needed, or just normal item
              icon: Icon(Icons.access_time), // Or any other
              label: 'المواقيت',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.bar_chart),
              label: 'إحصائيات',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.settings),
              label: 'الإعدادات',
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Main action (maybe Quick Tasbih)
        },
        backgroundColor: const Color(0xFF33D176),
        child: const Icon(Icons.add, color: Colors.black),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }
}
