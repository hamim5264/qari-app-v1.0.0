import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/localization/app_localizations.dart';
import '../../quran/screens/quran_home_screen.dart';
import '../../quran/screens/library_screen.dart';
import '../../user/screens/settings_screen.dart';
import '../../progress/screens/progress_screen.dart';
import '../../quran/widgets/recitation_bottom_bar.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const QuranHomeScreen(),
    const LibraryScreen(),
    const ProgressScreen(),
    const SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final t = AppLocalizations.of(context)!;

    return Scaffold(
      body: Stack(
        children: [
          _screens[_selectedIndex],
          const Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: RecitationBottomBar(),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF04271F) : const Color(0xFF04271F), // Dark green from design
          borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 20,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8.0),
            child: BottomNavigationBar(
              currentIndex: _selectedIndex,
              onTap: (index) => setState(() => _selectedIndex = index),
              type: BottomNavigationBarType.fixed,
              backgroundColor: Colors.transparent,
              elevation: 0,
              selectedItemColor: Colors.white,
              unselectedItemColor: Colors.white.withOpacity(0.5),
              selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
              unselectedLabelStyle: const TextStyle(fontSize: 12),
              items: [
                BottomNavigationBarItem(
                  icon: const Icon(Icons.home_outlined), 
                  activeIcon: const Icon(Icons.home), 
                  label: t.t("home"),
                ),
                BottomNavigationBarItem(
                  icon: const Icon(Icons.menu_book_outlined), 
                  activeIcon: const Icon(Icons.menu_book), 
                  label: t.t("library"),
                ),
                BottomNavigationBarItem(
                  icon: const Icon(Icons.bar_chart_outlined), 
                  activeIcon: const Icon(Icons.bar_chart), 
                  label: "Progress",
                ),
                BottomNavigationBarItem(
                  icon: const Icon(Icons.settings_outlined), 
                  activeIcon: const Icon(Icons.settings), 
                  label: t.t("settings"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
