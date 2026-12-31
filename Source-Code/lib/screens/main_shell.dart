import 'package:material_ui/material_ui.dart';

import '../core/constants/app_constants.dart';
import '../providers/app_state.dart';
import '../routes/app_routes.dart';
import '../widgets/gasguard_logo.dart';
import 'alerts/alerts_screen.dart';
import 'cylinders/cylinders_screen.dart';
import 'dashboard/dashboard_screen.dart';
import 'safety/safety_screen.dart';

/// Persistent navigation shell hosting GasGuard's primary destinations.
class MainShell extends StatelessWidget {
  const MainShell({
    super.key,
    required this.appState,
  });

  final AppState appState;

  static const List<String> _titles = [
    AppConstants.appName,
    'Cylinders',
    'Alerts',
    'Safety',
  ];

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: appState,
      builder: (context, _) {
        final selectedIndex = appState.selectedTabIndex;
        final pages = <Widget>[
          DashboardScreen(
            onNavigateTab: appState.setSelectedTabIndex,
            appState: appState,
          ),
          const CylindersScreen(),
          const AlertsScreen(),
          const SafetyScreen(),
        ];

        return Scaffold(
          appBar: AppBar(
            title: selectedIndex == 0
                ? const GasGuardLogoWordmark(onDark: true)
                : Text(_titles[selectedIndex]),
            actions: [
              IconButton(
                tooltip: 'Usage History',
                icon: const Icon(Icons.history_outlined),
                onPressed: () => Navigator.of(context).pushNamed(AppRoutes.usageHistory),
              ),
              IconButton(
                tooltip: 'Profile',
                icon: const Icon(Icons.person_outline),
                onPressed: () => Navigator.of(context).pushNamed(AppRoutes.profile),
              ),
              IconButton(
                tooltip: 'Settings',
                icon: const Icon(Icons.settings_outlined),
                onPressed: () => Navigator.of(context).pushNamed(AppRoutes.settings),
              ),
            ],
          ),
          body: SafeArea(
            child: IndexedStack(
              index: selectedIndex,
              children: pages,
            ),
          ),
          bottomNavigationBar: NavigationBar(
            selectedIndex: selectedIndex,
            onDestinationSelected: appState.setSelectedTabIndex,
            destinations: const [
              NavigationDestination(
                icon: Icon(Icons.dashboard_outlined),
                selectedIcon: Icon(Icons.dashboard),
                label: 'Dashboard',
              ),
              NavigationDestination(
                icon: Icon(Icons.propane_tank_outlined),
                selectedIcon: Icon(Icons.propane_tank),
                label: 'Cylinders',
              ),
              NavigationDestination(
                icon: Icon(Icons.notifications_outlined),
                selectedIcon: Icon(Icons.notifications),
                label: 'Alerts',
              ),
              NavigationDestination(
                icon: Icon(Icons.health_and_safety_outlined),
                selectedIcon: Icon(Icons.health_and_safety),
                label: 'Safety',
              ),
            ],
          ),
        );
      },
    );
  }
}
