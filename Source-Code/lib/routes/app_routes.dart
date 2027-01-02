import 'package:material_ui/material_ui.dart';

import '../providers/app_state.dart';
import '../screens/alerts/alerts_screen.dart';
import '../screens/auth/login_screen.dart';
import '../screens/auth/registration_screen.dart';
import '../screens/cylinders/cylinders_screen.dart';
import '../screens/learn/bookmarks_screen.dart';
import '../screens/learn/emergency_dos_donts_screen.dart';
import '../screens/learn/emergency_guide_screen.dart';
import '../screens/learn/gas_types_screen.dart';
import '../screens/learn/leak_causes_screen.dart';
import '../screens/learn/learning_modules_screen.dart';
import '../screens/learn/myth_vs_reality_screen.dart';
import '../screens/learn/prevention_guide_screen.dart';
import '../screens/learn/quick_reference_screen.dart';
import '../screens/learn/scenario_learning_screen.dart';
import '../screens/learn/special_awareness_screen.dart';
import '../screens/learn/warning_signs_screen.dart';
import '../screens/main_shell.dart';
import '../screens/preferences/preferences_screen.dart';
import '../screens/profile/profile_screen.dart';
import '../screens/safety/accessibility_emergency_screen.dart';
import '../screens/safety/emergency_contacts_screen.dart';
import '../screens/safety/family_emergency_plan_screen.dart';
import '../screens/safety/offline_handbook_screen.dart';
import '../screens/safety/safety_checklist_screen.dart';
import '../screens/safety/safety_screen.dart';
import '../screens/search/safety_search_screen.dart';
import '../screens/settings/language_settings_screen.dart';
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
  static const String gasTypes = '/gas-types';
  static const String leakCauses = '/leak-causes';
  static const String warningSigns = '/warning-signs';
  static const String preventionGuide = '/prevention-guide';
  static const String mythVsReality = '/myth-vs-reality';
  static const String learningModules = '/learning-modules';
  static const String bookmarks = '/bookmarks';
  static const String scenarioLearning = '/scenario-learning';
  static const String specialAwareness = '/special-awareness';
  static const String emergencyGuide = '/emergency-guide';
  static const String emergencyDosDonts = '/emergency-dos-donts';
  static const String quickReference = '/quick-reference';
  static const String emergencyContacts = '/emergency-contacts';
  static const String familyEmergencyPlan = '/family-emergency-plan';
  static const String offlineHandbook = '/offline-handbook';
  static const String accessibilityMode = '/accessibility-mode';
  static const String safetyChecklist = '/safety-checklist';
  static const String cylinders = '/cylinders';
  static const String alerts = '/alerts';
  static const String safety = '/safety';
  static const String safetySearch = '/safety-search';
  static const String usageHistory = '/usage-history';
  static const String settings = '/settings';
  static const String languageSettings = '/language-settings';

  static Map<String, WidgetBuilder> buildRoutes(AppState appState) {
    return {
      splash: (_) => const SplashScreen(),
      welcome: (_) => const WelcomeScreen(),
      register: (_) => RegistrationScreen(appState: appState),
      login: (_) => const LoginScreen(),
      home: (_) => MainShell(appState: appState),
      profile: (_) => ProfileScreen(appState: appState),
      preferences: (_) => PreferencesScreen(appState: appState),
      gasTypes: (_) => const GasTypesScreen(),
      leakCauses: (_) => const LeakCausesScreen(),
      warningSigns: (_) => const WarningSignsScreen(),
      preventionGuide: (_) => PreventionGuideScreen(appState: appState),
      mythVsReality: (_) => const MythVsRealityScreen(),
      learningModules: (_) => LearningModulesScreen(appState: appState),
      bookmarks: (_) => BookmarksScreen(appState: appState),
      scenarioLearning: (_) => const ScenarioLearningScreen(),
      specialAwareness: (_) => const SpecialAwarenessScreen(),
      emergencyGuide: (_) => EmergencyGuideScreen(appState: appState),
      emergencyDosDonts: (_) => const EmergencyDosDontsScreen(),
      quickReference: (_) => QuickReferenceScreen(appState: appState),
      emergencyContacts: (_) => EmergencyContactsScreen(appState: appState),
      familyEmergencyPlan: (_) => FamilyEmergencyPlanScreen(appState: appState),
      offlineHandbook: (_) => const OfflineHandbookScreen(),
      accessibilityMode: (_) => AccessibilityEmergencyScreen(appState: appState),
      safetyChecklist: (_) => SafetyChecklistScreen(appState: appState),
      cylinders: (_) => const _StandalonePage(
            title: 'Cylinders',
            child: CylindersScreen(),
          ),
      alerts: (_) => const _StandalonePage(
            title: 'Alerts',
            child: AlertsScreen(),
          ),
      safety: (_) => const _StandalonePage(
            title: 'Safety Center',
            child: SafetyScreen(),
          ),
      safetySearch: (_) => const SafetySearchScreen(),
      usageHistory: (_) => const UsageHistoryScreen(),
      settings: (_) => SettingsScreen(appState: appState),
      languageSettings: (_) => LanguageSettingsScreen(appState: appState),
    };
  }
}

class _StandalonePage extends StatelessWidget {
  const _StandalonePage({
    required this.title,
    required this.child,
  });

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: SafeArea(child: child),
    );
  }
}
