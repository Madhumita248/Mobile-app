import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../models/user_preferences.dart';
import '../../providers/app_state.dart';
import '../../theme/app_colors.dart';
import '../../widgets/section_header.dart';

/// Screen for configuring user category and gas usage preferences.
class PreferencesScreen extends StatefulWidget {
  const PreferencesScreen({
    super.key,
    required this.appState,
  });

  final AppState appState;

  @override
  State<PreferencesScreen> createState() => _PreferencesScreenState();
}

class _PreferencesScreenState extends State<PreferencesScreen> {
  late UserCategory _category;
  late GasType _gasType;
  late UsageFrequency _usageFrequency;
  late double _cylinderSizeKg;
  late int _lowGasThresholdPercent;
  late Set<String> _usagePurposes;
  late bool _autoRefillReminder;
  late bool _safetyCheckReminder;

  @override
  void initState() {
    super.initState();
    _loadFrom(widget.appState.userPreferences);
  }

  void _loadFrom(UserPreferences prefs) {
    _category = prefs.category;
    _gasType = prefs.gasType;
    _usageFrequency = prefs.usageFrequency;
    _cylinderSizeKg = prefs.cylinderSizeKg;
    _lowGasThresholdPercent = prefs.lowGasThresholdPercent;
    _usagePurposes = Set<String>.from(prefs.usagePurposes);
    _autoRefillReminder = prefs.autoRefillReminder;
    _safetyCheckReminder = prefs.safetyCheckReminder;
  }

  UserPreferences get _draft => UserPreferences(
        category: _category,
        gasType: _gasType,
        usageFrequency: _usageFrequency,
        cylinderSizeKg: _cylinderSizeKg,
        lowGasThresholdPercent: _lowGasThresholdPercent,
        usagePurposes: Set<String>.unmodifiable(_usagePurposes),
        autoRefillReminder: _autoRefillReminder,
        safetyCheckReminder: _safetyCheckReminder,
      );

  IconData _categoryIcon(UserCategory category) => switch (category) {
        UserCategory.household => Icons.home_outlined,
        UserCategory.commercial => Icons.storefront_outlined,
        UserCategory.hostel => Icons.apartment_outlined,
        UserCategory.industrial => Icons.factory_outlined,
        UserCategory.rural => Icons.agriculture_outlined,
      };

  String _formatWeight(double kg) {
    final isWhole = kg == kg.roundToDouble();
    return isWhole ? '${kg.toInt()} kg' : '${kg.toStringAsFixed(1)} kg';
  }

  void _togglePurpose(String purpose) {
    setState(() {
      if (_usagePurposes.contains(purpose)) {
        if (_usagePurposes.length > 1) {
          _usagePurposes.remove(purpose);
        }
      } else {
        _usagePurposes.add(purpose);
      }
    });
  }

  void _resetDefaults() {
    setState(() => _loadFrom(const UserPreferences()));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Preferences reset to defaults.')),
    );
  }

  void _savePreferences() {
    widget.appState.updateUserPreferences(_draft);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Preferences saved.')),
    );
    Navigator.of(context).maybePop();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final draft = _draft;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Gas Preferences'),
        actions: [
          IconButton(
            tooltip: 'Reset defaults',
            icon: const Icon(Icons.restart_alt),
            onPressed: _resetDefaults,
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppConstants.spacingMd),
          children: [
            _PreferencesSummaryCard(draft: draft, isDark: isDark),
            const SizedBox(height: AppConstants.spacingLg),
            const SectionHeader(title: 'User Category'),
            ...UserCategory.values.map(
              (category) => Padding(
                padding: const EdgeInsets.only(bottom: AppConstants.spacingSm),
                child: _CategoryOptionTile(
                  icon: _categoryIcon(category),
                  title: category.label,
                  subtitle: category.description,
                  selected: _category == category,
                  isDark: isDark,
                  onTap: () => setState(() => _category = category),
                ),
              ),
            ),
            const SizedBox(height: AppConstants.spacingMd),
            const SectionHeader(title: 'Primary Gas Type'),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppConstants.spacingMd),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: AppConstants.spacingSm,
                      runSpacing: AppConstants.spacingSm,
                      children: GasType.values.map((type) {
                        return ChoiceChip(
                          label: Text(type.label),
                          selected: _gasType == type,
                          onSelected: (_) => setState(() => _gasType = type),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: AppConstants.spacingSm),
                    Text(
                      _gasType.description,
                      style: theme.textTheme.bodyMedium?.copyWith(fontSize: 13),
                    ),
                  ],
                ),
              ),
            ),
            if (draft.usesCylinders) ...[
              const SizedBox(height: AppConstants.spacingLg),
              const SectionHeader(title: 'Standard Cylinder Size'),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppConstants.spacingMd),
                  child: Wrap(
                    spacing: AppConstants.spacingSm,
                    runSpacing: AppConstants.spacingSm,
                    children: kStandardCylinderSizesKg.map((sizeKg) {
                      return ChoiceChip(
                        label: Text(_formatWeight(sizeKg)),
                        selected: _cylinderSizeKg == sizeKg,
                        onSelected: (_) => setState(() => _cylinderSizeKg = sizeKg),
                      );
                    }).toList(),
                  ),
                ),
              ),
            ],
            const SizedBox(height: AppConstants.spacingLg),
            const SectionHeader(title: 'Usage Intensity'),
            Card(
              child: RadioGroup<UsageFrequency>(
                groupValue: _usageFrequency,
                onChanged: (value) {
                  if (value != null) {
                    setState(() => _usageFrequency = value);
                  }
                },
                child: Column(
                  children: [
                    for (int i = 0; i < UsageFrequency.values.length; i++) ...[
                      if (i > 0) const Divider(),
                      RadioListTile<UsageFrequency>(
                        value: UsageFrequency.values[i],
                        title: Text(
                          UsageFrequency.values[i].label,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        subtitle: Text(
                          '${UsageFrequency.values[i].description} (~${UsageFrequency.values[i].estimatedKgPerDay} kg/day)',
                        ),
                        activeColor: isDark ? AppColors.tealLight : AppColors.teal,
                      ),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppConstants.spacingLg),
            const SectionHeader(title: 'Primary Usage Purposes'),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppConstants.spacingMd),
                child: Wrap(
                  spacing: AppConstants.spacingSm,
                  runSpacing: AppConstants.spacingSm,
                  children: kGasUsagePurposes.map((purpose) {
                    return FilterChip(
                      label: Text(purpose),
                      selected: _usagePurposes.contains(purpose),
                      onSelected: (_) => _togglePurpose(purpose),
                    );
                  }).toList(),
                ),
              ),
            ),
            const SizedBox(height: AppConstants.spacingLg),
            const SectionHeader(title: 'Alerts & Reminders'),
            Card(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      AppConstants.spacingMd,
                      AppConstants.spacingMd,
                      AppConstants.spacingMd,
                      AppConstants.spacingXs,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Low Gas Alert Threshold',
                              style: theme.textTheme.bodyLarge?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              '$_lowGasThresholdPercent%',
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                color: isDark ? AppColors.orangeLight : AppColors.orange,
                              ),
                            ),
                          ],
                        ),
                        Slider(
                          value: _lowGasThresholdPercent.toDouble(),
                          min: 10,
                          max: 50,
                          divisions: 8,
                          label: '$_lowGasThresholdPercent%',
                          activeColor: AppColors.orange,
                          onChanged: (value) => setState(
                            () => _lowGasThresholdPercent = value.round(),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Divider(),
                  SwitchListTile(
                    title: const Text('Auto Refill Reminder'),
                    subtitle: const Text(
                      'Notify before estimated cylinder depletion',
                    ),
                    value: _autoRefillReminder,
                    activeThumbColor: AppColors.teal,
                    onChanged: (value) => setState(() => _autoRefillReminder = value),
                  ),
                  const Divider(),
                  SwitchListTile(
                    title: const Text('Safety Check Reminder'),
                    subtitle: const Text(
                      'Monthly hose, regulator, and valve inspection alerts',
                    ),
                    value: _safetyCheckReminder,
                    activeThumbColor: AppColors.teal,
                    onChanged: (value) => setState(() => _safetyCheckReminder = value),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppConstants.spacingLg),
            SizedBox(
              height: 52,
              child: FilledButton.icon(
                onPressed: _savePreferences,
                icon: const Icon(Icons.check_circle_outline),
                label: const Text('Save Preferences'),
              ),
            ),
            const SizedBox(height: AppConstants.spacingMd),
          ],
        ),
      ),
    );
  }
}

class _PreferencesSummaryCard extends StatelessWidget {
  const _PreferencesSummaryCard({
    required this.draft,
    required this.isDark,
  });

  final UserPreferences draft;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final bgColor = isDark ? AppColors.navyLight : AppColors.navy;

    return Card(
      color: bgColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConstants.radiusLg),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.spacingLg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Usage Profile Summary',
              style: TextStyle(
                color: AppColors.tealLight,
                fontSize: 12,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.4,
              ),
            ),
            const SizedBox(height: AppConstants.spacingXs),
            Text(
              draft.summary,
              style: const TextStyle(
                color: AppColors.white,
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: AppConstants.spacingMd),
            Wrap(
              spacing: AppConstants.spacingLg,
              runSpacing: AppConstants.spacingSm,
              children: [
                _SummaryMetric(
                  label: 'Est. daily usage',
                  value: '~${draft.estimatedDailyUsageKg} kg/day',
                ),
                if (draft.usesCylinders)
                  _SummaryMetric(
                    label: '${draft.formattedCylinderSize} cylinder',
                    value: '~${draft.estimatedDaysPerCylinder} days',
                  ),
                _SummaryMetric(
                  label: 'Alert at',
                  value: '${draft.lowGasThresholdPercent}% left',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _SummaryMetric extends StatelessWidget {
  const _SummaryMetric({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: AppColors.textSecondaryDark,
            fontSize: 11,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: const TextStyle(
            color: AppColors.white,
            fontSize: 15,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

class _CategoryOptionTile extends StatelessWidget {
  const _CategoryOptionTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.selected,
    required this.isDark,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final bool selected;
  final bool isDark;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final borderColor = selected
        ? (isDark ? AppColors.tealLight : AppColors.teal)
        : (isDark ? AppColors.borderDark : AppColors.borderLight);
    final fillColor = selected
        ? (isDark ? AppColors.teal.withValues(alpha: 0.16) : AppColors.tealSoft)
        : (isDark ? AppColors.surfaceDark : AppColors.white);

    return Card(
      color: fillColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConstants.radiusMd),
        side: BorderSide(color: borderColor, width: selected ? 1.8 : 1),
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: selected
              ? AppColors.teal
              : (isDark ? AppColors.navyLight : AppColors.scaffoldLight),
          child: Icon(
            icon,
            color: selected
                ? AppColors.white
                : (isDark ? AppColors.tealLight : AppColors.navy),
            size: 20,
          ),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Text(subtitle),
        trailing: selected
            ? Icon(
                Icons.check_circle,
                color: isDark ? AppColors.tealLight : AppColors.teal,
              )
            : null,
        onTap: onTap,
      ),
    );
  }
}
