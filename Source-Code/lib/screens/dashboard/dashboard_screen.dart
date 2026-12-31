import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../models/gas_status.dart';
import '../../models/safety_topic.dart';
import '../../providers/app_state.dart';
import '../../routes/app_routes.dart';
import '../../theme/app_colors.dart';
import '../../widgets/section_header.dart';

/// Home dashboard with live safety summary, quick access cards, and safety topics.
class DashboardScreen extends StatefulWidget {
  const DashboardScreen({
    super.key,
    required this.onNavigateTab,
    this.appState,
  });

  final ValueChanged<int> onNavigateTab;
  final AppState? appState;

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  SafetyTopicPriority? _selectedPriority;

  List<SafetyTopic> get _filteredTopics {
    final filter = _selectedPriority;
    if (filter == null) return kSafetyTopics;
    return kSafetyTopics.where((topic) => topic.priority == filter).toList();
  }

  String _greetingName(String fullName) {
    final trimmed = fullName.trim();
    if (trimmed.isEmpty) return 'there';
    return trimmed.split(RegExp(r'\s+')).first;
  }

  IconData _topicIcon(SafetyTopicCategory category) => switch (category) {
        SafetyTopicCategory.leakDetection => Icons.sensors_outlined,
        SafetyTopicCategory.ventilation => Icons.air_outlined,
        SafetyTopicCategory.cylinderCare => Icons.propane_tank_outlined,
        SafetyTopicCategory.emergency => Icons.warning_amber_rounded,
        SafetyTopicCategory.appliances => Icons.plumbing_outlined,
        SafetyTopicCategory.inspection => Icons.fact_check_outlined,
      };

  Color _priorityColor(SafetyTopicPriority priority) => switch (priority) {
        SafetyTopicPriority.essential => AppColors.orange,
        SafetyTopicPriority.recommended => AppColors.teal,
        SafetyTopicPriority.tip => AppColors.info,
      };

  void _openTopicSheet(SafetyTopic topic) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = _priorityColor(topic.priority);

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      backgroundColor: isDark ? AppColors.surfaceDark : AppColors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppConstants.radiusLg),
        ),
      ),
      builder: (sheetContext) {
        final theme = Theme.of(sheetContext);

        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              AppConstants.spacingLg,
              AppConstants.spacingXs,
              AppConstants.spacingLg,
              AppConstants.spacingLg,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 22,
                      backgroundColor: accent.withValues(alpha: 0.14),
                      child: Icon(_topicIcon(topic.category), color: accent),
                    ),
                    const SizedBox(width: AppConstants.spacingMd),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            topic.title,
                            style: theme.textTheme.titleLarge,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '${topic.priority.label} • ${topic.readTimeMinutes} min read',
                            style: theme.textTheme.bodyMedium?.copyWith(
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
                  topic.subtitle,
                  style: theme.textTheme.bodyLarge,
                ),
                const SizedBox(height: AppConstants.spacingMd),
                for (int i = 0; i < topic.steps.length; i++)
                  Padding(
                    padding: const EdgeInsets.only(bottom: AppConstants.spacingSm),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 24,
                          height: 24,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: accent.withValues(alpha: 0.14),
                            shape: BoxShape.circle,
                          ),
                          child: Text(
                            '${i + 1}',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: accent,
                            ),
                          ),
                        ),
                        const SizedBox(width: AppConstants.spacingSm),
                        Expanded(
                          child: Text(
                            topic.steps[i],
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: theme.textTheme.bodyLarge?.color,
                              height: 1.4,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                const SizedBox(height: AppConstants.spacingMd),
                FilledButton(
                  onPressed: () => Navigator.of(sheetContext).pop(),
                  child: const Text('Got It'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final state = widget.appState;
    final userName = state == null ? 'there' : _greetingName(state.userProfile.name);
    final prefSummary = state?.userPreferences.summary ?? 'Household • LPG • Moderate';
    final topics = _filteredTopics;

    final quickActions = <_QuickAccessItem>[
      _QuickAccessItem(
        icon: Icons.propane_tank_outlined,
        color: AppColors.teal,
        title: 'Cylinders',
        subtitle: 'Track levels',
        onTap: () => Navigator.of(context).pushNamed(AppRoutes.cylinders),
      ),
      _QuickAccessItem(
        icon: Icons.notifications_active_outlined,
        color: AppColors.orange,
        title: 'Alerts',
        subtitle: 'Safety notices',
        onTap: () => Navigator.of(context).pushNamed(AppRoutes.alerts),
      ),
      _QuickAccessItem(
        icon: Icons.health_and_safety_outlined,
        color: AppColors.navy,
        title: 'Safety Center',
        subtitle: 'Guides & help',
        onTap: () => Navigator.of(context).pushNamed(AppRoutes.safety),
      ),
      _QuickAccessItem(
        icon: Icons.history_outlined,
        color: AppColors.teal,
        title: 'Usage History',
        subtitle: 'Past refills',
        onTap: () => Navigator.of(context).pushNamed(AppRoutes.usageHistory),
      ),
      _QuickAccessItem(
        icon: Icons.tune_outlined,
        color: AppColors.orange,
        title: 'Preferences',
        subtitle: 'Gas profile',
        onTap: () => Navigator.of(context).pushNamed(AppRoutes.preferences),
      ),
      _QuickAccessItem(
        icon: Icons.person_outline,
        color: AppColors.navy,
        title: 'My Profile',
        subtitle: 'Account info',
        onTap: () => widget.onNavigateTab(3),
      ),
    ];

    return ListView(
      padding: const EdgeInsets.all(AppConstants.spacingMd),
      children: [
        _StatusHeroCard(
          greetingName: userName,
          status: GasSafetyLevel.safe,
          preferenceSummary: prefSummary,
          isDark: isDark,
          onOpenPreferences: () =>
              Navigator.of(context).pushNamed(AppRoutes.preferences),
        ),
        const SizedBox(height: AppConstants.spacingLg),
        const SectionHeader(title: 'Quick Access'),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: AppConstants.spacingSm,
            mainAxisSpacing: AppConstants.spacingSm,
            mainAxisExtent: 86,
          ),
          itemCount: quickActions.length,
          itemBuilder: (context, index) => _QuickAccessCard(
            item: quickActions[index],
            isDark: isDark,
          ),
        ),
        const SizedBox(height: AppConstants.spacingLg),
        SectionHeader(
          title: 'Safety Topics',
          trailing: Text(
            '${topics.length} ${topics.length == 1 ? 'guide' : 'guides'}',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 13),
          ),
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(right: AppConstants.spacingSm),
                child: ChoiceChip(
                  label: const Text('All'),
                  selected: _selectedPriority == null,
                  onSelected: (_) => setState(() => _selectedPriority = null),
                ),
              ),
              ...SafetyTopicPriority.values.map(
                (priority) => Padding(
                  padding: const EdgeInsets.only(right: AppConstants.spacingSm),
                  child: ChoiceChip(
                    label: Text(priority.label),
                    selected: _selectedPriority == priority,
                    onSelected: (_) => setState(() => _selectedPriority = priority),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppConstants.spacingSm),
        ...topics.map(
          (topic) => Padding(
            padding: const EdgeInsets.only(bottom: AppConstants.spacingSm),
            child: _SafetyTopicCard(
              topic: topic,
              icon: _topicIcon(topic.category),
              accentColor: _priorityColor(topic.priority),
              onTap: () => _openTopicSheet(topic),
            ),
          ),
        ),
        const SizedBox(height: AppConstants.spacingXs),
        _DailyTipBanner(isDark: isDark),
        const SizedBox(height: AppConstants.spacingSm),
      ],
    );
  }
}

class _StatusHeroCard extends StatelessWidget {
  const _StatusHeroCard({
    required this.greetingName,
    required this.status,
    required this.preferenceSummary,
    required this.isDark,
    required this.onOpenPreferences,
  });

  final String greetingName;
  final GasSafetyLevel status;
  final String preferenceSummary;
  final bool isDark;
  final VoidCallback onOpenPreferences;

  @override
  Widget build(BuildContext context) {
    return Card(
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
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Hello, $greetingName',
                        style: const TextStyle(
                          color: AppColors.textSecondaryDark,
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'System Status: ${status.label}',
                        style: const TextStyle(
                          color: AppColors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ),
                CircleAvatar(
                  radius: 26,
                  backgroundColor: AppColors.teal.withValues(alpha: 0.22),
                  child: const Icon(
                    Icons.shield_outlined,
                    color: AppColors.tealLight,
                    size: 28,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppConstants.spacingSm),
            Text(
              status.summary,
              style: const TextStyle(
                color: AppColors.textSecondaryDark,
                fontSize: 13,
                height: 1.4,
              ),
            ),
            const SizedBox(height: AppConstants.spacingMd),
            InkWell(
              onTap: onOpenPreferences,
              borderRadius: BorderRadius.circular(20),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: AppColors.white.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.tune_outlined,
                      size: 14,
                      color: AppColors.orangeLight,
                    ),
                    const SizedBox(width: 6),
                    Flexible(
                      child: Text(
                        preferenceSummary,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: AppColors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _QuickAccessItem {
  const _QuickAccessItem({
    required this.icon,
    required this.color,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final Color color;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
}

class _QuickAccessCard extends StatelessWidget {
  const _QuickAccessCard({
    required this.item,
    required this.isDark,
  });

  final _QuickAccessItem item;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final iconColor = isDark && item.color == AppColors.navy
        ? AppColors.tealLight
        : item.color;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: item.onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 12,
          ),
          child: Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: iconColor.withValues(alpha: 0.14),
                child: Icon(item.icon, color: iconColor, size: 20),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.labelLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      item.subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodyMedium?.copyWith(fontSize: 12),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SafetyTopicCard extends StatelessWidget {
  const _SafetyTopicCard({
    required this.topic,
    required this.icon,
    required this.accentColor,
    required this.onTap,
  });

  final SafetyTopic topic;
  final IconData icon;
  final Color accentColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.spacingMd),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 22,
                backgroundColor: accentColor.withValues(alpha: 0.14),
                child: Icon(icon, color: accentColor, size: 22),
              ),
              const SizedBox(width: AppConstants.spacingMd),
              Expanded(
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
                            color: accentColor.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            topic.priority.label,
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: accentColor,
                            ),
                          ),
                        ),
                        const SizedBox(width: AppConstants.spacingSm),
                        Text(
                          '${topic.readTimeMinutes} min read',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      topic.title,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      topic.subtitle,
                      style: theme.textTheme.bodyMedium?.copyWith(fontSize: 13),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppConstants.spacingXs),
              const Icon(Icons.chevron_right),
            ],
          ),
        ),
      ),
    );
  }
}

class _DailyTipBanner extends StatelessWidget {
  const _DailyTipBanner({required this.isDark});

  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final bgColor = isDark
        ? AppColors.orange.withValues(alpha: 0.16)
        : AppColors.orangeSoft;
    final textColor = isDark ? AppColors.textPrimaryDark : const Color(0xFF7C2D12);

    return Card(
      color: bgColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConstants.radiusMd),
        side: BorderSide(color: AppColors.orange.withValues(alpha: 0.35)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.spacingMd),
        child: Row(
          children: [
            const Icon(Icons.lightbulb_outline, color: AppColors.orange),
            const SizedBox(width: AppConstants.spacingSm),
            Expanded(
              child: Text(
                'Safety tip: Turn off the regulator knob before leaving home overnight or during travel.',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: textColor,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
