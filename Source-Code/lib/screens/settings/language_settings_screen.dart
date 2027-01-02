import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../models/app_language.dart';
import '../../providers/app_state.dart';
import '../../theme/app_colors.dart';
import '../../widgets/section_header.dart';

/// Allows users to choose their preferred app language from an alphabetical list.
class LanguageSettingsScreen extends StatelessWidget {
  const LanguageSettingsScreen({
    super.key,
    required this.appState,
  });

  final AppState appState;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ListenableBuilder(
      listenable: appState,
      builder: (context, _) {
        final selectedCode = appState.languageCode;
        final strings = appState.strings;

        return Scaffold(
          appBar: AppBar(title: Text(strings.language)),
          body: SafeArea(
            child: ListView(
              padding: const EdgeInsets.all(AppConstants.spacingMd),
              children: [
                const SectionHeader(title: 'Supported Languages (A–Z)'),
                Card(
                  clipBehavior: Clip.antiAlias,
                  child: Column(
                    children: [
                      for (int i = 0; i < kSupportedLanguages.length; i++) ...[
                        if (i > 0) const Divider(height: 1),
                        _LanguageTile(
                          language: kSupportedLanguages[i],
                          selected: kSupportedLanguages[i].code == selectedCode,
                          onTap: () {
                            final lang = kSupportedLanguages[i];
                            appState.setLanguageCode(lang.code);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Language changed to ${lang.name} (${lang.nativeName}).',
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: AppConstants.spacingSm),
                Text(
                  'Selected language applies immediately across GasGuard navigation and headings.',
                  style: theme.textTheme.bodySmall,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _LanguageTile extends StatelessWidget {
  const _LanguageTile({
    required this.language,
    required this.selected,
    required this.onTap,
  });

  final AppLanguage language;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        radius: 18,
        backgroundColor: selected
            ? AppColors.teal
            : AppColors.navy.withValues(alpha: 0.1),
        child: Text(
          language.code.toUpperCase(),
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w800,
            color: selected ? AppColors.white : AppColors.navy,
          ),
        ),
      ),
      title: Text(
        language.name,
        style: TextStyle(
          fontWeight: selected ? FontWeight.w800 : FontWeight.w600,
        ),
      ),
      subtitle: Text(language.nativeName),
      trailing: selected
          ? const Icon(Icons.check_circle, color: AppColors.teal)
          : const Icon(Icons.radio_button_unchecked),
      onTap: onTap,
    );
  }
}
