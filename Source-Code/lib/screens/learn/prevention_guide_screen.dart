import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../models/prevention_tip.dart';
import '../../providers/app_state.dart';
import '../../theme/app_colors.dart';
import '../../widgets/section_header.dart';

/// Interactive prevention guide with categorized safety tips and progress checklist.
class PreventionGuideScreen extends StatefulWidget {
  const PreventionGuideScreen({
    super.key,
    required this.appState,
  });

  final AppState appState;

  @override
  State<PreventionGuideScreen> createState() => _PreventionGuideScreenState();
}

class _PreventionGuideScreenState extends State<PreventionGuideScreen> {
  PreventionCategory? _selectedCategory;

  List<PreventionTip> get _filteredTips {
    final filter = _selectedCategory;
    if (filter == null) return kPreventionTips;
    return kPreventionTips.where((tip) => tip.category == filter).toList();
  }

  Color _categoryColor(PreventionCategory category) => switch (category) {
        PreventionCategory.dailyHabits => AppColors.teal,
        PreventionCategory.equipment => AppColors.orange,
        PreventionCategory.storage => AppColors.info,
        PreventionCategory.delivery => AppColors.navyLight,
      };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Prevention Guide'),
        actions: [
          IconButton(
            tooltip: 'Reset checklist',
            icon: const Icon(Icons.restart_alt),
            onPressed: () {
              widget.appState.resetPreventionTips();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Prevention checklist reset.')),
              );
            },
          ),
        ],
      ),
      body: ListenableBuilder(
        listenable: widget.appState,
        builder: (context, _) {
          final checkedCount = widget.appState.checkedPreventionTipIds.length;
          final totalCount = kPreventionTips.length;
          final progress = totalCount == 0 ? 0.0 : checkedCount / totalCount;
          final tips = _filteredTips;

          return SafeArea(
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
                              backgroundColor: AppColors.teal,
                              child: Icon(
                                Icons.verified_user_outlined,
                                color: AppColors.white,
                              ),
                            ),
                            SizedBox(width: AppConstants.spacingMd),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Prevent Leaks First',
                                    style: TextStyle(
                                      color: AppColors.white,
                                      fontSize: 19,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                  SizedBox(height: 2),
                                  Text(
                                    'Check off practical habits to protect your kitchen every day.',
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
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Checklist Progress',
                              style: TextStyle(
                                color: AppColors.textSecondaryDark,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              '$checkedCount of $totalCount done',
                              style: const TextStyle(
                                color: AppColors.tealLight,
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        ClipRRect(
                          borderRadius:
                              BorderRadius.circular(AppConstants.radiusSm),
                          child: LinearProgressIndicator(
                            value: progress,
                            minHeight: 6,
                            backgroundColor:
                                AppColors.white.withValues(alpha: 0.16),
                            valueColor: const AlwaysStoppedAnimation<Color>(
                              AppColors.orange,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: AppConstants.spacingMd),
                const SectionHeader(title: 'Safety Routine'),
                const Card(
                  child: Padding(
                    padding: EdgeInsets.all(AppConstants.spacingMd),
                    child: Column(
                      children: [
                        _RoutineRow(
                          frequency: 'Daily',
                          task: 'Turn off burner knobs & regulator after cooking.',
                          color: AppColors.teal,
                        ),
                        Divider(height: 18),
                        _RoutineRow(
                          frequency: 'Swap',
                          task: 'Inspect seal, rubber washer, and run a soap check.',
                          color: AppColors.orange,
                        ),
                        Divider(height: 18),
                        _RoutineRow(
                          frequency: 'Monthly',
                          task: 'Check hose cracks, clamp tightness, and airflow.',
                          color: AppColors.info,
                        ),
                        Divider(height: 18),
                        _RoutineRow(
                          frequency: 'Yearly',
                          task: 'Schedule a certified appliance & pipeline inspection.',
                          color: AppColors.navyLight,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: AppConstants.spacingLg),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      Padding(
                        padding:
                            const EdgeInsets.only(right: AppConstants.spacingSm),
                        child: ChoiceChip(
                          label: const Text('All'),
                          selected: _selectedCategory == null,
                          onSelected: (_) =>
                              setState(() => _selectedCategory = null),
                        ),
                      ),
                      ...PreventionCategory.values.map(
                        (category) => Padding(
                          padding: const EdgeInsets.only(
                            right: AppConstants.spacingSm,
                          ),
                          child: ChoiceChip(
                            label: Text(category.label),
                            selected: _selectedCategory == category,
                            onSelected: (_) =>
                                setState(() => _selectedCategory = category),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppConstants.spacingMd),
                SectionHeader(
                  title: 'Prevention Checklist',
                  trailing: Text(
                    '${tips.length} ${tips.length == 1 ? 'tip' : 'tips'}',
                    style: theme.textTheme.bodyMedium?.copyWith(fontSize: 13),
                  ),
                ),
                ...tips.map((tip) {
                  final checked =
                      widget.appState.isPreventionTipChecked(tip.id);
                  final accent = _categoryColor(tip.category);

                  return Padding(
                    padding:
                        const EdgeInsets.only(bottom: AppConstants.spacingSm),
                    child: Card(
                      clipBehavior: Clip.antiAlias,
                      child: CheckboxListTile(
                        value: checked,
                        activeColor: AppColors.teal,
                        controlAffinity: ListTileControlAffinity.leading,
                        onChanged: (_) =>
                            widget.appState.togglePreventionTip(tip.id),
                        title: Row(
                          children: [
                            Expanded(
                              child: Text(
                                tip.title,
                                style: TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 14.5,
                                  decoration: checked
                                      ? TextDecoration.lineThrough
                                      : null,
                                ),
                              ),
                            ),
                          ],
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 3),
                            Text(
                              tip.description,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                fontSize: 12.5,
                                height: 1.35,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: accent.withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                tip.category.label,
                                style: TextStyle(
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w700,
                                  color: isDark && accent == AppColors.navyLight
                                      ? AppColors.tealLight
                                      : accent,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _RoutineRow extends StatelessWidget {
  const _RoutineRow({
    required this.frequency,
    required this.task,
    required this.color,
  });

  final String frequency;
  final String task;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final badgeColor =
        isDark && color == AppColors.navyLight ? AppColors.tealLight : color;

    return Row(
      children: [
        SizedBox(
          width: 72,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: badgeColor.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              frequency,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: badgeColor,
              ),
            ),
          ),
        ),
        const SizedBox(width: AppConstants.spacingSm),
        Expanded(
          child: Text(
            task,
            style: theme.textTheme.bodyLarge?.copyWith(fontSize: 13),
          ),
        ),
      ],
    );
  }
}
