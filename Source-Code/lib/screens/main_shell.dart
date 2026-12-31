import 'package:material_ui/material_ui.dart';

import '../core/constants/app_constants.dart';
import '../providers/app_state.dart';
import '../routes/app_routes.dart';
import '../widgets/gasguard_logo.dart';
import 'dashboard/dashboard_screen.dart';
import 'learn/learn_screen.dart';
import 'profile/profile_screen.dart';
import 'quiz/quiz_screen.dart';

/// Persistent navigation shell hosting Home, Learn, Quiz, and Profile tabs.
class MainShell extends StatelessWidget {
  const MainShell({
    super.key,
    required this.appState,
  });

  final AppState appState;

  static const List<String> _titles = [
    AppConstants.appName,
    'Learn',
    'Quiz',
    'Profile',
  ];

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: appState,
      builder: (context, _) {
        final selectedIndex = appState.selectedTabIndex.clamp(0, 3);
        final pages = <Widget>[
          DashboardScreen(
            onNavigateTab: appState.setSelectedTabIndex,
            appState: appState,
          ),
          LearnScreen(appState: appState),
          const QuizScreen(),
          ProfileScreen(appState: appState, embedded: true),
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
                onPressed: () =>
                    Navigator.of(context).pushNamed(AppRoutes.usageHistory),
              ),
              IconButton(
                tooltip: 'Settings',
                icon: const Icon(Icons.settings_outlined),
                onPressed: () =>
                    Navigator.of(context).pushNamed(AppRoutes.settings),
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
                icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(Icons.home),
                label: 'Home',
              ),
              NavigationDestination(
                icon: Icon(Icons.menu_book_outlined),
                selectedIcon: Icon(Icons.menu_book),
                label: 'Learn',
              ),
              NavigationDestination(
                icon: Icon(Icons.quiz_outlined),
                selectedIcon: Icon(Icons.quiz),
                label: 'Quiz',
              ),
              NavigationDestination(
                icon: Icon(Icons.person_outline),
                selectedIcon: Icon(Icons.person),
                label: 'Profile',
              ),
            ],
          ),
        );
      },
    );
  }
}
