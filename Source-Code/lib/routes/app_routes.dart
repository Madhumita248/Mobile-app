import 'package:material_ui/material_ui.dart';

import '../providers/app_state.dart';
import '../screens/auth/login_screen.dart';
import '../screens/auth/registration_screen.dart';
import '../screens/main_shell.dart';
import '../screens/preferences/preferences_screen.dart';
import '../screens/profile/profile_screen.dart';
import '../screens/settings/settings_screen.dart';
import '../screens/splash/splash_screen.dart';
import '../screens/usage/usage_history_screen.dart';
import '../screens/welcome/welcome_screen.dart';

/// Named route identifiers and route builder registry for GasGuard.
abstract final class AppRoutes {
  static const String splash = '/splash';
  static const String welcome = '/welcome';
  static const String register = '/register';
  static const String login = '/login';
  static const String home = '/';
  static const String profile = '/profile';
  static const String preferences = '/preferences';
  static const String usageHistory = '/usage-history';
  static const String settings = '/settings';

  static Map<String, WidgetBuilder> buildRoutes(AppState appState) {
    return {
      splash: (_) => const SplashScreen(),
      welcome: (_) => const WelcomeScreen(),
      register: (_) => RegistrationScreen(appState: appState),
      login: (_) => const LoginScreen(),
      home: (_) => MainShell(appState: appState),
      profile: (_) => ProfileScreen(appState: appState),
      preferences: (_) => PreferencesScreen(appState: appState),
      usageHistory: (_) => const UsageHistoryScreen(),
      settings: (_) => SettingsScreen(appState: appState),
    };
  }
}
