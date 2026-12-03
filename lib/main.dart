import 'package:flutter/material.dart';
import 'screens/fixes_screen.dart';
import 'screens/home_screen.dart';
import 'screens/permissions_screen.dart';
import 'screens/report_screen.dart';
import 'screens/scan_screen.dart';
import 'theme.dart';

void main() => runApp(const Honour90App());

class Honour90App extends StatelessWidget {
  const Honour90App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Honour 90 — Performance Diagnostic',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: AppColors.bg,
        colorScheme: ColorScheme.fromSeed(
            seedColor: AppColors.accent, brightness: Brightness.dark),
        useMaterial3: true,
        cardTheme: const CardThemeData(color: AppColors.surface),
        filledButtonTheme: FilledButtonThemeData(
            style: FilledButton.styleFrom(
                backgroundColor: AppColors.accent,
                foregroundColor: Colors.black)),
        outlinedButtonTheme: OutlinedButtonThemeData(
            style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.accent,
                side: const BorderSide(color: AppColors.accent))),
      ),
      home: const Honour90Home(),
    );
  }
}

class Honour90Home extends StatefulWidget {
  const Honour90Home({super.key});
  @override
  State<Honour90Home> createState() => _Honour90HomeState();
}

class _Honour90HomeState extends State<Honour90Home> {
  int _index = 0;

  void _goTo(int i) => setState(() => _index = i);

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeScreen(
          onGoToScan: () => _goTo(1), onGoToPermissions: () => _goTo(2)),
      const ScanScreen(),
      const PermissionsScreen(),
      const ReportScreen(),
      const FixesScreen(),
    ];
    return Scaffold(
      appBar: AppBar(
        title: const Text('Honour 90 · Diagnostic'),
        backgroundColor: AppColors.bg,
        foregroundColor: AppColors.ink,
      ),
      body: IndexedStack(index: _index, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: _goTo,
        backgroundColor: AppColors.surface,
        indicatorColor: AppColors.accent.withValues(alpha: 0.2),
        destinations: const [
          NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home),
              label: 'Home'),
          NavigationDestination(
              icon: Icon(Icons.search_outlined),
              selectedIcon: Icon(Icons.search),
              label: 'Scan'),
          NavigationDestination(
              icon: Icon(Icons.checklist_outlined),
              selectedIcon: Icon(Icons.checklist),
              label: 'Permissions'),
          NavigationDestination(
              icon: Icon(Icons.assessment_outlined),
              selectedIcon: Icon(Icons.assessment),
              label: 'Report'),
          NavigationDestination(
              icon: Icon(Icons.build_outlined),
              selectedIcon: Icon(Icons.build),
              label: 'Fixes'),
        ],
      ),
    );
  }
}
