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

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: appState,
      builder: (context, _) {
        final selectedIndex = appState.selectedTabIndex.clamp(0, 3);
        final strings = appState.strings;
        final titles = [
          AppConstants.appName,
          strings.learn,
          strings.quiz,
          strings.profile,
        ];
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
                : Text(titles[selectedIndex]),
            actions: [
              IconButton(
                tooltip: 'Search Safety',
                icon: const Icon(Icons.search),
                onPressed: () =>
                    Navigator.of(context).pushNamed(AppRoutes.safetySearch),
              ),
              IconButton(
                tooltip: 'Usage History',
                icon: const Icon(Icons.history_outlined),
                onPressed: () =>
                    Navigator.of(context).pushNamed(AppRoutes.usageHistory),
              ),
              IconButton(
                tooltip: strings.settings,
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
            destinations: [
              NavigationDestination(
                icon: const Icon(Icons.home_outlined),
                selectedIcon: const Icon(Icons.home),
                label: strings.home,
              ),
              NavigationDestination(
                icon: const Icon(Icons.menu_book_outlined),
                selectedIcon: const Icon(Icons.menu_book),
                label: strings.learn,
              ),
              NavigationDestination(
                icon: const Icon(Icons.quiz_outlined),
                selectedIcon: const Icon(Icons.quiz),
                label: strings.quiz,
              ),
              NavigationDestination(
                icon: const Icon(Icons.person_outline),
                selectedIcon: const Icon(Icons.person),
                label: strings.profile,
              ),
            ],
          ),
        );
      },
    );
  }
}
