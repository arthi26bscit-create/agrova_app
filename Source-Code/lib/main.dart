import 'package:flutter/material.dart';
import 'screens/about_screen.dart';
import 'screens/calendar_screen.dart';
import 'screens/explore_screen.dart';
import 'screens/home_screen.dart';
import 'screens/quiz_screen.dart';
import 'theme/agrova_theme.dart';

void main() {
  runApp(const AgrovaApp());
}

class AgrovaApp extends StatelessWidget {
  const AgrovaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Agrova - Farming Traditions',
      debugShowCheckedModeBanner: false,
      theme: AgrovaTheme.lightTheme,
      darkTheme: AgrovaTheme.darkTheme,
      themeMode: ThemeMode.system,
      home: const AgrovaShell(),
    );
  }
}

class AgrovaShell extends StatefulWidget {
  const AgrovaShell({super.key});

  @override
  State<AgrovaShell> createState() => _AgrovaShellState();
}

class _AgrovaShellState extends State<AgrovaShell> {
  int _currentIndex = 0;
  final Set<String> _savedIds = {'terrace-farming'};

  void _toggleSave(String id) {
    setState(() {
      if (_savedIds.contains(id)) {
        _savedIds.remove(id);
      } else {
        _savedIds.add(id);
      }
    });
  }

  void _goToTab(int index) {
    setState(() => _currentIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final screens = [
      HomeScreen(
        savedIds: _savedIds,
        onToggleSave: _toggleSave,
        onNavigateTab: _goToTab,
      ),
      ExploreScreen(
        savedIds: _savedIds,
        onToggleSave: _toggleSave,
      ),
      const CalendarScreen(),
      const QuizScreen(),
      AboutScreen(
        savedCount: _savedIds.length,
        onExploreTraditions: () => _goToTab(1),
      ),
    ];

    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: screens,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: _goToTab,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.agriculture_outlined),
            selectedIcon: Icon(Icons.agriculture_rounded),
            label: 'Traditions',
          ),
          NavigationDestination(
            icon: Icon(Icons.celebration_outlined),
            selectedIcon: Icon(Icons.celebration_rounded),
            label: 'Culture',
          ),
          NavigationDestination(
            icon: Icon(Icons.quiz_outlined),
            selectedIcon: Icon(Icons.quiz_rounded),
            label: 'Quiz',
          ),
          NavigationDestination(
            icon: Icon(Icons.info_outline_rounded),
            selectedIcon: Icon(Icons.info_rounded),
            label: 'About',
          ),
        ],
      ),
    );
  }
}
