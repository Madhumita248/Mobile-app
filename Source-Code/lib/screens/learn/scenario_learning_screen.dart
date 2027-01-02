import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../models/emergency_scenario.dart';
import '../../theme/app_colors.dart';
import '../../widgets/section_header.dart';

/// Interactive practice screen with fictional gas emergency scenarios.
class ScenarioLearningScreen extends StatefulWidget {
  const ScenarioLearningScreen({super.key});

  @override
  State<ScenarioLearningScreen> createState() => _ScenarioLearningScreenState();
}

class _ScenarioLearningScreenState extends State<ScenarioLearningScreen> {
  final Map<String, int> _selectedChoices = {};

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final practicedCount = _selectedChoices.length;
    final total = kEmergencyScenarios.length;

    return Scaffold(
      appBar: AppBar(title: const Text('Scenario Learning')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppConstants.spacingMd),
          children: [
            Card(
              color: isDark ? AppColors.navyLight : AppColors.navy,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppConstants.radiusLg),
              ),
              child: Padding(
                padding: const EdgeInsets.all(AppConstants.spacingLg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        CircleAvatar(
                          radius: 22,
                          backgroundColor: AppColors.orange,
                          child: Icon(
                            Icons.theater_comedy_outlined,
                            color: AppColors.white,
                          ),
                        ),
                        SizedBox(width: AppConstants.spacingMd),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Practice Real Emergencies',
                                style: TextStyle(
                                  color: AppColors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              SizedBox(height: 2),
                              Text(
                                'Choose a response to see the outcome and safety reasoning.',
                                style: TextStyle(
                                  color: AppColors.textSecondaryDark,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppConstants.spacingMd),
                    Text(
                      '$practicedCount of $total scenarios practiced',
                      style: const TextStyle(
                        color: AppColors.tealLight,
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 6),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(AppConstants.radiusSm),
                      child: LinearProgressIndicator(
                        value: total == 0 ? 0 : practicedCount / total,
                        minHeight: 7,
                        backgroundColor: AppColors.white.withValues(alpha: 0.16),
                        valueColor: const AlwaysStoppedAnimation<Color>(
                          AppColors.tealLight,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppConstants.spacingLg),
            const SectionHeader(title: 'Fictional Emergency Scenarios'),
            for (final scenario in kEmergencyScenarios) ...[
              _ScenarioCard(
                scenario: scenario,
                selectedChoiceIndex: _selectedChoices[scenario.id],
                onSelectChoice: (index) {
                  setState(() {
                    _selectedChoices[scenario.id] = index;
                  });
                },
              ),
              const SizedBox(height: AppConstants.spacingMd),
            ],
          ],
        ),
      ),
    );
  }
}

class _ScenarioCard extends StatelessWidget {
  const _ScenarioCard({
    required this.scenario,
    required this.selectedChoiceIndex,
    required this.onSelectChoice,
  });

  final EmergencyScenario scenario;
  final int? selectedChoiceIndex;
  final ValueChanged<int> onSelectChoice;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final selectedChoice = selectedChoiceIndex != null
        ? scenario.choices[selectedChoiceIndex!]
        : null;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.spacingMd),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.orange.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    scenario.setting,
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: AppColors.orange,
                    ),
                  ),
                ),
                const SizedBox(width: AppConstants.spacingSm),
                Text(
                  scenario.difficulty,
                  style: theme.textTheme.bodySmall,
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              scenario.title,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              scenario.situation,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.textTheme.bodyLarge?.color,
                height: 1.35,
              ),
            ),
            const SizedBox(height: AppConstants.spacingSm),
            for (int i = 0; i < scenario.choices.length; i++) ...[
              _ChoiceButton(
                label: scenario.choices[i].label,
                selected: selectedChoiceIndex == i,
                isRecommended: scenario.choices[i].isRecommended,
                revealed: selectedChoice != null,
                onTap: () => onSelectChoice(i),
              ),
              const SizedBox(height: 6),
            ],
            if (selectedChoice != null) ...[
              const SizedBox(height: 4),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(AppConstants.spacingSm),
                decoration: BoxDecoration(
                  color: selectedChoice.isRecommended
                      ? (isDark
                          ? AppColors.teal.withValues(alpha: 0.16)
                          : AppColors.tealSoft)
                      : (isDark
                          ? AppColors.danger.withValues(alpha: 0.16)
                          : const Color(0xFFFEECEC)),
                  borderRadius: BorderRadius.circular(AppConstants.radiusSm),
                  border: Border.all(
                    color: (selectedChoice.isRecommended
                            ? AppColors.teal
                            : AppColors.danger)
                        .withValues(alpha: 0.4),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      selectedChoice.isRecommended
                          ? 'Recommended: ${selectedChoice.outcome}'
                          : 'Unsafe choice: ${selectedChoice.outcome}',
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 13,
                        color: selectedChoice.isRecommended
                            ? AppColors.teal
                            : AppColors.danger,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      selectedChoice.explanation,
                      style: theme.textTheme.bodySmall?.copyWith(
                        height: 1.35,
                        color: theme.textTheme.bodyLarge?.color,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _ChoiceButton extends StatelessWidget {
  const _ChoiceButton({
    required this.label,
    required this.selected,
    required this.isRecommended,
    required this.revealed,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final bool isRecommended;
  final bool revealed;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    Color borderColor = theme.dividerColor.withValues(alpha: 0.4);
    IconData icon = Icons.radio_button_unchecked;
    Color iconColor = theme.disabledColor;

    if (revealed && isRecommended) {
      borderColor = AppColors.teal;
      icon = Icons.check_circle;
      iconColor = AppColors.teal;
    } else if (revealed && selected && !isRecommended) {
      borderColor = AppColors.danger;
      icon = Icons.cancel;
      iconColor = AppColors.danger;
    } else if (selected) {
      borderColor = AppColors.orange;
      icon = Icons.radio_button_checked;
      iconColor = AppColors.orange;
    }

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppConstants.radiusSm),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(AppConstants.spacingSm),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppConstants.radiusSm),
          border: Border.all(color: borderColor, width: selected ? 1.5 : 1),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 18, color: iconColor),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                label,
                style: theme.textTheme.bodySmall?.copyWith(
                  fontSize: 13,
                  color: theme.textTheme.bodyLarge?.color,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
