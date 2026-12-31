import 'package:material_ui/material_ui.dart';

import 'core/constants.dart';
import 'screens/dashboard_screen.dart';
import 'screens/forgotten_items_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/splash_screen.dart';
import 'screens/trips_screen.dart';
import 'theme/app_theme.dart';

class PackSmartApp extends StatefulWidget {
  const PackSmartApp({super.key, this.showSplash = true});

  final bool showSplash;

  @override
  State<PackSmartApp> createState() => _PackSmartAppState();
}

class _PackSmartAppState extends State<PackSmartApp> {
  final ThemeMode _themeMode = ThemeMode.system;
  late bool _showingSplash = widget.showSplash;
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final destinations = <Widget>[
      DashboardScreen(
        onOpenTrips: () => setState(() => _selectedIndex = 1),
        onOpenTemplates: () => setState(() => _selectedIndex = 1),
        onCreateTrip: () => setState(() => _selectedIndex = 1),
        onOpenForgotten: () => setState(() => _selectedIndex = 2),
      ),
      const TripsScreen(),
      const ForgottenItemsScreen(),
      const SettingsScreen(),
    ];

    return MaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _themeMode,
      home: _showingSplash
          ? SplashScreen(
              onFinished: () => setState(() => _showingSplash = false),
            )
          : Scaffold(
              body: IndexedStack(index: _selectedIndex, children: destinations),
              bottomNavigationBar: NavigationBar(
                selectedIndex: _selectedIndex,
                onDestinationSelected: (index) =>
                    setState(() => _selectedIndex = index),
                destinations: const [
                  NavigationDestination(
                    icon: Icon(Icons.home_outlined),
                    selectedIcon: Icon(Icons.home),
                    label: 'Home',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.luggage_outlined),
                    selectedIcon: Icon(Icons.luggage),
                    label: 'Saved trips',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.warning_amber_outlined),
                    selectedIcon: Icon(Icons.warning_amber_rounded),
                    label: 'Forgotten',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.settings_outlined),
                    selectedIcon: Icon(Icons.settings),
                    label: 'Settings',
                  ),
                ],
              ),
            ),
    );
  }
}
