import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../models/audience_safety_guide.dart';
import '../../theme/app_colors.dart';
import '../../widgets/section_header.dart';

/// Simplified safety education tailored for children, elderly users, and workplaces.
class SpecialAwarenessScreen extends StatefulWidget {
  const SpecialAwarenessScreen({super.key});

  @override
  State<SpecialAwarenessScreen> createState() => _SpecialAwarenessScreenState();
}

class _SpecialAwarenessScreenState extends State<SpecialAwarenessScreen> {
  AudienceGroup _selectedGroup = AudienceGroup.children;
  bool _largeText = false;
  final Set<String> _checkedItems = <String>{};

  AudienceSafetyGuide get _activeGuide => kAudienceSafetyGuides.firstWhere(
        (guide) => guide.group == _selectedGroup,
      );

  IconData _groupIcon(AudienceGroup group) => switch (group) {
        AudienceGroup.children => Icons.child_care_outlined,
        AudienceGroup.elderly => Icons.elderly_outlined,
        AudienceGroup.workplaces => Icons.business_outlined,
      };

  Color _groupAccent(AudienceGroup group) => switch (group) {
        AudienceGroup.children => AppColors.orange,
        AudienceGroup.elderly => AppColors.teal,
        AudienceGroup.workplaces => AppColors.info,
      };

  String _itemKey(AudienceGroup group, int index) => '${group.name}_$index';

  void _selectGroup(AudienceGroup group) {
    setState(() {
      _selectedGroup = group;
    });
  }

  void _toggleItem(String key) {
    setState(() {
      if (!_checkedItems.add(key)) {
        _checkedItems.remove(key);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final guide = _activeGuide;
    final accent = _groupAccent(guide.group);
    final textBoost = _largeText ? 2.5 : 0.0;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Special Awareness'),
        actions: [
          IconButton(
            tooltip: _largeText ? 'Standard text size' : 'Large text size',
            icon: Icon(
              _largeText ? Icons.text_decrease_outlined : Icons.text_increase_outlined,
            ),
            onPressed: () => setState(() => _largeText = !_largeText),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppConstants.spacingMd),
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: AudienceGroup.values.map((group) {
                  final selected = _selectedGroup == group;
                  return Padding(
                    padding: const EdgeInsets.only(right: AppConstants.spacingSm),
                    child: ChoiceChip(
                      avatar: Icon(
                        _groupIcon(group),
                        size: 18,
                        color: selected
                            ? (isDark ? AppColors.tealLight : AppColors.navy)
                            : null,
                      ),
                      label: Text(group.label),
                      selected: selected,
                      onSelected: (_) => _selectGroup(group),
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: AppConstants.spacingMd),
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
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 24,
                          backgroundColor: accent,
                          child: Icon(
                            _groupIcon(guide.group),
                            color: AppColors.white,
                            size: 26,
                          ),
                        ),
                        const SizedBox(width: AppConstants.spacingMd),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                guide.heroTitle,
                                style: TextStyle(
                                  color: AppColors.white,
                                  fontSize: 19 + textBoost,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                guide.group.subtitle,
                                style: TextStyle(
                                  color: AppColors.tealLight,
                                  fontSize: 12.5 + textBoost * 0.5,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppConstants.spacingSm),
                    Text(
                      guide.heroSummary,
                      style: TextStyle(
                        color: AppColors.textSecondaryDark,
                        fontSize: 13.5 + textBoost,
                        height: 1.45,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppConstants.spacingMd),
            Card(
              color: isDark
                  ? accent.withValues(alpha: 0.16)
                  : accent.withValues(alpha: 0.10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppConstants.radiusMd),
                side: BorderSide(color: accent.withValues(alpha: 0.4)),
              ),
              child: Padding(
                padding: const EdgeInsets.all(AppConstants.spacingMd),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.star_outline_rounded, color: accent, size: 24),
                    const SizedBox(width: AppConstants.spacingSm),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Golden Rule',
                            style: TextStyle(
                              fontSize: 12.5 + textBoost * 0.5,
                              fontWeight: FontWeight.w800,
                              color: accent,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            guide.goldenRule,
                            style: theme.textTheme.bodyLarge?.copyWith(
                              fontSize: 14.5 + textBoost,
                              fontWeight: FontWeight.w700,
                              height: 1.35,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppConstants.spacingLg),
            const SectionHeader(title: 'Simple Action Steps'),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppConstants.spacingMd),
                child: Column(
                  children: [
                    for (int i = 0; i < guide.quickSteps.length; i++) ...[
                      if (i > 0) const SizedBox(height: AppConstants.spacingSm),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 26 + textBoost,
                            height: 26 + textBoost,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: accent.withValues(alpha: 0.14),
                              shape: BoxShape.circle,
                            ),
                            child: Text(
                              '${i + 1}',
                              style: TextStyle(
                                fontSize: 12.5 + textBoost * 0.5,
                                fontWeight: FontWeight.w800,
                                color: accent,
                              ),
                            ),
                          ),
                          const SizedBox(width: AppConstants.spacingSm),
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.only(top: 3),
                              child: Text(
                                guide.quickSteps[i],
                                style: theme.textTheme.bodyLarge?.copyWith(
                                  fontSize: 14 + textBoost,
                                  height: 1.4,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppConstants.spacingLg),
            const SectionHeader(title: 'Easy Rules to Remember'),
            ...guide.rules.map((rule) {
              final ruleColor = rule.isDo ? AppColors.teal : AppColors.danger;
              return Padding(
                padding: const EdgeInsets.only(bottom: AppConstants.spacingSm),
                child: Card(
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: ruleColor.withValues(alpha: 0.14),
                      child: Icon(
                        rule.isDo ? Icons.check_circle_outline : Icons.block_outlined,
                        color: ruleColor,
                      ),
                    ),
                    title: Text(
                      rule.title,
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 14.5 + textBoost,
                      ),
                    ),
                    subtitle: Text(
                      rule.description,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontSize: 13 + textBoost * 0.8,
                        height: 1.35,
                      ),
                    ),
                  ),
                ),
              );
            }),
            const SizedBox(height: AppConstants.spacingMd),
            const SectionHeader(title: 'Quick Readiness Check'),
            Card(
              clipBehavior: Clip.antiAlias,
              child: Column(
                children: [
                  for (int i = 0; i < guide.readinessItems.length; i++) ...[
                    if (i > 0) const Divider(),
                    CheckboxListTile(
                      value: _checkedItems.contains(_itemKey(guide.group, i)),
                      activeColor: AppColors.teal,
                      controlAffinity: ListTileControlAffinity.leading,
                      title: Text(
                        guide.readinessItems[i],
                        style: TextStyle(
                          fontSize: 14 + textBoost,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      onChanged: (_) => _toggleItem(_itemKey(guide.group, i)),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: AppConstants.spacingMd),
          ],
        ),
      ),
    );
  }
}
