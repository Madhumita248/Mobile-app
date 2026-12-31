import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../models/safety_topic.dart';
import '../../providers/app_state.dart';
import '../../routes/app_routes.dart';
import '../../theme/app_colors.dart';
import '../../widgets/empty_state_card.dart';
import '../../widgets/section_header.dart';
import 'topic_detail_screen.dart';

/// Gas safety awareness library with search, category filtering, and progress tracking.
class LearnScreen extends StatefulWidget {
  const LearnScreen({
    super.key,
    this.appState,
  });

  final AppState? appState;

  @override
  State<LearnScreen> createState() => _LearnScreenState();
}

class _LearnScreenState extends State<LearnScreen> {
  final TextEditingController _searchController = TextEditingController();
  SafetyTopicCategory? _selectedCategory;
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<SafetyTopic> get _filteredTopics {
    return kSafetyTopics.where((topic) {
      final matchesCategory =
          _selectedCategory == null || topic.category == _selectedCategory;
      return matchesCategory && topic.matchesQuery(_query);
    }).toList();
  }

  void _clearFilters() {
    _searchController.clear();
    setState(() {
      _query = '';
      _selectedCategory = null;
    });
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

  void _openTopic(SafetyTopic topic) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => TopicDetailScreen(
          topic: topic,
          appState: widget.appState,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final topics = _filteredTopics;

    Widget buildList() {
      final completedCount = widget.appState?.completedTopicIds.length ?? 0;
      final totalCount = kSafetyTopics.length;
      final progress = totalCount == 0 ? 0.0 : completedCount / totalCount;

      return ListView(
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
                        radius: 24,
                        backgroundColor: AppColors.teal,
                        child: Icon(
                          Icons.menu_book_outlined,
                          color: AppColors.white,
                        ),
                      ),
                      SizedBox(width: AppConstants.spacingMd),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Safety Learning Hub',
                              style: TextStyle(
                                color: AppColors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'Explore gas safety guides, do’s & don’ts, and checklists.',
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
                        'Library Progress',
                        style: TextStyle(
                          color: AppColors.textSecondaryDark,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        '$completedCount of $totalCount completed',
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
                    borderRadius: BorderRadius.circular(AppConstants.radiusSm),
                    child: LinearProgressIndicator(
                      value: progress,
                      minHeight: 6,
                      backgroundColor: AppColors.white.withValues(alpha: 0.16),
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
          Card(
            clipBehavior: Clip.antiAlias,
            color: isDark
                ? AppColors.orange.withValues(alpha: 0.14)
                : AppColors.orangeSoft,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppConstants.radiusMd),
              side: BorderSide(color: AppColors.orange.withValues(alpha: 0.35)),
            ),
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: AppColors.orange,
                child: Icon(
                  Icons.local_fire_department_outlined,
                  color: AppColors.white,
                ),
              ),
              title: const Text(
                'Gas Types Guide',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
              subtitle: const Text(
                'Compare LPG, PNG, CNG, Biogas, and Carbon Monoxide',
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.of(context).pushNamed(AppRoutes.gasTypes),
            ),
          ),
          const SizedBox(height: AppConstants.spacingSm),
          Card(
            clipBehavior: Clip.antiAlias,
            color: isDark
                ? AppColors.danger.withValues(alpha: 0.14)
                : const Color(0xFFFEECEC),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppConstants.radiusMd),
              side: BorderSide(color: AppColors.danger.withValues(alpha: 0.3)),
            ),
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: AppColors.danger,
                child: Icon(
                  Icons.warning_amber_rounded,
                  color: AppColors.white,
                ),
              ),
              title: const Text(
                'Causes of Gas Leaks',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
              subtitle: const Text(
                'Spot common leak risks, signs, and prevention tips',
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () =>
                  Navigator.of(context).pushNamed(AppRoutes.leakCauses),
            ),
          ),
          const SizedBox(height: AppConstants.spacingSm),
          Card(
            clipBehavior: Clip.antiAlias,
            color: isDark
                ? AppColors.teal.withValues(alpha: 0.14)
                : AppColors.tealSoft,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppConstants.radiusMd),
              side: BorderSide(color: AppColors.teal.withValues(alpha: 0.35)),
            ),
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: AppColors.teal,
                child: Icon(
                  Icons.visibility_outlined,
                  color: AppColors.white,
                ),
              ),
              title: const Text(
                'Warning Signs',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
              subtitle: const Text(
                'Illustrated odor, sound, flame, and symptom clues',
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () =>
                  Navigator.of(context).pushNamed(AppRoutes.warningSigns),
            ),
          ),
          const SizedBox(height: AppConstants.spacingSm),
          Card(
            clipBehavior: Clip.antiAlias,
            color: isDark
                ? AppColors.navyLight.withValues(alpha: 0.7)
                : const Color(0xFFEAF0F6),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppConstants.radiusMd),
              side: BorderSide(
                color: isDark ? AppColors.borderDark : AppColors.borderLight,
              ),
            ),
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: AppColors.navy,
                child: Icon(
                  Icons.verified_user_outlined,
                  color: AppColors.white,
                ),
              ),
              title: const Text(
                'Prevention Guide',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
              subtitle: const Text(
                'Practical safety habits and interactive checklist',
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () =>
                  Navigator.of(context).pushNamed(AppRoutes.preventionGuide),
            ),
          ),
          const SizedBox(height: AppConstants.spacingSm),
          Card(
            clipBehavior: Clip.antiAlias,
            color: isDark
                ? AppColors.orange.withValues(alpha: 0.14)
                : AppColors.orangeSoft,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppConstants.radiusMd),
              side: BorderSide(color: AppColors.orange.withValues(alpha: 0.35)),
            ),
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: AppColors.orange,
                child: Icon(
                  Icons.fact_check_outlined,
                  color: AppColors.white,
                ),
              ),
              title: const Text(
                'Myth vs Reality',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
              subtitle: const Text(
                'Test common gas beliefs and uncover the facts',
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () =>
                  Navigator.of(context).pushNamed(AppRoutes.mythVsReality),
            ),
          ),
          const SizedBox(height: AppConstants.spacingSm),
          Card(
            clipBehavior: Clip.antiAlias,
            color: isDark
                ? AppColors.teal.withValues(alpha: 0.16)
                : AppColors.tealSoft,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppConstants.radiusMd),
              side: BorderSide(color: AppColors.teal.withValues(alpha: 0.35)),
            ),
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: AppColors.teal,
                child: Icon(
                  Icons.school_outlined,
                  color: AppColors.white,
                ),
              ),
              title: const Text(
                'Learning Modules',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
              subtitle: const Text(
                '4 short interactive courses with quick checks',
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () =>
                  Navigator.of(context).pushNamed(AppRoutes.learningModules),
            ),
          ),
          const SizedBox(height: AppConstants.spacingSm),
          Card(
            clipBehavior: Clip.antiAlias,
            color: isDark
                ? AppColors.navyLight.withValues(alpha: 0.7)
                : const Color(0xFFEAF0F6),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppConstants.radiusMd),
              side: BorderSide(
                color: isDark ? AppColors.borderDark : AppColors.borderLight,
              ),
            ),
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: AppColors.navy,
                child: Icon(
                  Icons.groups_outlined,
                  color: AppColors.white,
                ),
              ),
              title: const Text(
                'Special Awareness',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
              subtitle: const Text(
                'Simplified guides for children, elderly, and workplaces',
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () =>
                  Navigator.of(context).pushNamed(AppRoutes.specialAwareness),
            ),
          ),
          const SizedBox(height: AppConstants.spacingSm),
          Card(
            clipBehavior: Clip.antiAlias,
            color: isDark
                ? AppColors.danger.withValues(alpha: 0.16)
                : const Color(0xFFFEECEC),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppConstants.radiusMd),
              side: BorderSide(color: AppColors.danger.withValues(alpha: 0.4)),
            ),
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: AppColors.danger,
                child: Icon(
                  Icons.emergency_outlined,
                  color: AppColors.white,
                ),
              ),
              title: const Text(
                'Emergency Guide',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
              subtitle: const Text(
                'Immediate 6-step leak actions & emergency numbers',
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () =>
                  Navigator.of(context).pushNamed(AppRoutes.emergencyGuide),
            ),
          ),
          const SizedBox(height: AppConstants.spacingMd),
          TextField(
            controller: _searchController,
            onChanged: (value) => setState(() => _query = value),
            decoration: InputDecoration(
              hintText: 'Search safety topics...',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: _query.isEmpty
                  ? null
                  : IconButton(
                      tooltip: 'Clear search',
                      icon: const Icon(Icons.close),
                      onPressed: () {
                        _searchController.clear();
                        setState(() => _query = '');
                      },
                    ),
            ),
          ),
          const SizedBox(height: AppConstants.spacingSm),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: AppConstants.spacingSm),
                  child: ChoiceChip(
                    label: const Text('All'),
                    selected: _selectedCategory == null,
                    onSelected: (_) => setState(() => _selectedCategory = null),
                  ),
                ),
                ...SafetyTopicCategory.values.map(
                  (category) => Padding(
                    padding: const EdgeInsets.only(right: AppConstants.spacingSm),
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
            title: 'Awareness Library',
            trailing: Text(
              '${topics.length} ${topics.length == 1 ? 'topic' : 'topics'}',
              style: theme.textTheme.bodyMedium?.copyWith(fontSize: 13),
            ),
          ),
          if (topics.isEmpty)
            EmptyStateCard(
              icon: Icons.search_off_outlined,
              title: 'No Matching Topics',
              message: 'Try another search keyword or clear your category filter.',
              action: OutlinedButton(
                onPressed: _clearFilters,
                child: const Text('Clear Filters'),
              ),
            )
          else
            ...topics.map((topic) {
              final accent = _priorityColor(topic.priority);
              final isCompleted =
                  widget.appState?.isTopicCompleted(topic.id) ?? false;

              return Padding(
                padding: const EdgeInsets.only(bottom: AppConstants.spacingSm),
                child: Card(
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: () => _openTopic(topic),
                    child: Padding(
                      padding: const EdgeInsets.all(AppConstants.spacingMd),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CircleAvatar(
                            radius: 22,
                            backgroundColor: isCompleted
                                ? AppColors.teal.withValues(alpha: 0.16)
                                : accent.withValues(alpha: 0.14),
                            child: Icon(
                              isCompleted
                                  ? Icons.check_circle_outline
                                  : _topicIcon(topic.category),
                              color: isCompleted ? AppColors.teal : accent,
                            ),
                          ),
                          const SizedBox(width: AppConstants.spacingMd),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Wrap(
                                  spacing: AppConstants.spacingSm,
                                  crossAxisAlignment: WrapCrossAlignment.center,
                                  children: [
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
                                        topic.priority.label,
                                        style: TextStyle(
                                          fontSize: 11,
                                          fontWeight: FontWeight.w700,
                                          color: accent,
                                        ),
                                      ),
                                    ),
                                    Text(
                                      '${topic.category.label} • ${topic.readTimeMinutes}m',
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
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    fontSize: 13,
                                  ),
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
                ),
              );
            }),
        ],
      );
    }

    if (widget.appState == null) return buildList();
    return ListenableBuilder(
      listenable: widget.appState!,
      builder: (context, _) => buildList(),
    );
  }
}
