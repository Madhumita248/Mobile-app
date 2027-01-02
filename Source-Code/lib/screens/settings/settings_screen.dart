import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../providers/app_state.dart';
import '../../routes/app_routes.dart';
import '../../theme/app_colors.dart';
import '../../widgets/gasguard_logo.dart';
import '../../widgets/section_header.dart';

/// Application preferences, appearance mode, and safety notification settings.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({
    super.key,
    required this.appState,
  });

  final AppState appState;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: appState,
      builder: (context, _) {
        final profile = appState.userProfile;
        final preferences = appState.userPreferences;
        final selectedLang = appState.selectedLanguage;
        final isDark = Theme.of(context).brightness == Brightness.dark;

        return Scaffold(
          appBar: AppBar(
            title: Text(appState.strings.settings),
          ),
          body: ListView(
            padding: const EdgeInsets.all(AppConstants.spacingMd),
            children: [
              const SectionHeader(title: 'Account'),
              Card(
                child: Column(
                  children: [
                    ListTile(
                      leading: CircleAvatar(
                        backgroundColor: isDark ? AppColors.teal : AppColors.navy,
                        child: Text(
                          profile.initials,
                          style: const TextStyle(
                            color: AppColors.white,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      title: Text(
                        profile.name.isEmpty ? 'GasGuard Member' : profile.name,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      subtitle: Text(
                        profile.email.isEmpty ? 'Manage your profile' : profile.email,
                      ),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => Navigator.of(context).pushNamed(AppRoutes.profile),
                    ),
                    const Divider(),
                    ListTile(
                      leading: const Icon(Icons.tune_outlined),
                      title: const Text(
                        'Gas Preferences',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                      subtitle: Text(preferences.summary),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => Navigator.of(context).pushNamed(AppRoutes.preferences),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppConstants.spacingLg),
              const SectionHeader(title: 'Appearance'),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppConstants.spacingMd),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Theme Mode',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w500,
                            ),
                      ),
                      const SizedBox(height: AppConstants.spacingSm),
                      SegmentedButton<ThemeMode>(
                        segments: const [
                          ButtonSegment(value: ThemeMode.system, label: Text('System')),
                          ButtonSegment(value: ThemeMode.light, label: Text('Light')),
                          ButtonSegment(value: ThemeMode.dark, label: Text('Dark')),
                        ],
                        selected: {appState.themeMode},
                        onSelectionChanged: (selection) => appState.setThemeMode(selection.first),
                      ),
                      const Divider(height: AppConstants.spacingLg),
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: const Icon(Icons.language_outlined),
                        title: Text(
                          appState.strings.language,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        subtitle: Text(
                          '${selectedLang.name} (${selectedLang.nativeName})',
                        ),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: () => Navigator.of(context)
                            .pushNamed(AppRoutes.languageSettings),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppConstants.spacingLg),
              const SectionHeader(title: 'Accessibility'),
              Card(
                child: Column(
                  children: [
                    SwitchListTile(
                      secondary: const Icon(Icons.accessibility_new_outlined),
                      title: const Text(
                        'Emergency Accessibility Mode',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                      subtitle: const Text(
                        'High-contrast, large-text emergency layout',
                      ),
                      value: appState.accessibilityMode,
                      activeThumbColor: AppColors.teal,
                      onChanged: (enabled) {
                        appState.setAccessibilityMode(enabled);
                        if (enabled) {
                          Navigator.of(context)
                              .pushNamed(AppRoutes.accessibilityMode);
                        }
                      },
                    ),
                    const Divider(),
                    ListTile(
                      leading: const Icon(Icons.open_in_new_outlined),
                      title: const Text(
                        'Open Simple Emergency Interface',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () {
                        appState.setAccessibilityMode(true);
                        Navigator.of(context)
                            .pushNamed(AppRoutes.accessibilityMode);
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppConstants.spacingLg),
              const SectionHeader(title: 'About'),
              const Card(
                child: ListTile(
                  leading: GasGuardLogo(size: 40),
                  title: Text(AppConstants.appName),
                  subtitle: Text('Version ${AppConstants.appVersion}'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
