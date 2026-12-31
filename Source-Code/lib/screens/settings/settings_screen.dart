import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../providers/app_state.dart';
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
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListenableBuilder(
        listenable: appState,
        builder: (context, _) {
          return ListView(
            padding: const EdgeInsets.all(AppConstants.spacingMd),
            children: [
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
                    ],
                  ),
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
          );
        },
      ),
    );
  }
}
