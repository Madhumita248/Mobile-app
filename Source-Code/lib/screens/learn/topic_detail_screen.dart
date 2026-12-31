import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../models/safety_topic.dart';
import '../../providers/app_state.dart';
import '../../theme/app_colors.dart';
import '../../widgets/section_header.dart';

/// Full reading view for a single gas safety topic in the awareness library.
class TopicDetailScreen extends StatelessWidget {
  const TopicDetailScreen({
    super.key,
    required this.topic,
    this.appState,
  });

  final SafetyTopic topic;
  final AppState? appState;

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

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final accent = _priorityColor(topic.priority);

    Widget buildBody() {
      final completed = appState?.isTopicCompleted(topic.id) ?? false;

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
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 24,
                        backgroundColor: accent.withValues(alpha: 0.22),
                        child: Icon(
                          _topicIcon(topic.category),
                          color: AppColors.white,
                          size: 24,
                        ),
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: accent,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          topic.priority.label,
                          style: const TextStyle(
                            color: AppColors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppConstants.spacingMd),
                  Text(
                    topic.title,
                    style: const TextStyle(
                      color: AppColors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: AppConstants.spacingXs),
                  Text(
                    topic.subtitle,
                    style: const TextStyle(
                      color: AppColors.textSecondaryDark,
                      fontSize: 14,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: AppConstants.spacingMd),
                  Wrap(
                    spacing: AppConstants.spacingSm,
                    runSpacing: AppConstants.spacingSm,
                    children: [
                      _MetaPill(
                        icon: Icons.folder_outlined,
                        label: topic.category.label,
                      ),
                      _MetaPill(
                        icon: Icons.schedule_outlined,
                        label: '${topic.readTimeMinutes} min read',
                      ),
                      if (completed)
                        const _MetaPill(
                          icon: Icons.check_circle_outline,
                          label: 'Completed',
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          if (topic.keyTakeaway.isNotEmpty) ...[
            const SizedBox(height: AppConstants.spacingLg),
            Card(
              color: isDark
                  ? AppColors.teal.withValues(alpha: 0.16)
                  : AppColors.tealSoft,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppConstants.radiusMd),
                side: BorderSide(color: AppColors.teal.withValues(alpha: 0.35)),
              ),
              child: Padding(
                padding: const EdgeInsets.all(AppConstants.spacingMd),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.lightbulb_outline,
                      color: isDark ? AppColors.tealLight : AppColors.teal,
                    ),
                    const SizedBox(width: AppConstants.spacingSm),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Key Takeaway',
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 13,
                              color: isDark ? AppColors.tealLight : AppColors.navy,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            topic.keyTakeaway,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: theme.textTheme.bodyLarge?.color,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
          const SizedBox(height: AppConstants.spacingLg),
          const SectionHeader(title: 'Step-by-Step Guide'),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppConstants.spacingMd),
              child: Column(
                children: [
                  for (int i = 0; i < topic.steps.length; i++) ...[
                    if (i > 0) const SizedBox(height: AppConstants.spacingSm),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 26,
                          height: 26,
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
                          child: Padding(
                            padding: const EdgeInsets.only(top: 3),
                            child: Text(
                              topic.steps[i],
                              style: theme.textTheme.bodyLarge?.copyWith(
                                fontSize: 14,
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
          if (topic.dos.isNotEmpty) ...[
            const SizedBox(height: AppConstants.spacingLg),
            const SectionHeader(title: "Do's"),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppConstants.spacingMd),
                child: Column(
                  children: topic.dos
                      .map(
                        (item) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Icon(
                                Icons.check_circle_outline,
                                size: 20,
                                color: AppColors.teal,
                              ),
                              const SizedBox(width: AppConstants.spacingSm),
                              Expanded(
                                child: Text(
                                  item,
                                  style: theme.textTheme.bodyLarge?.copyWith(
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                      .toList(),
                ),
              ),
            ),
          ],
          if (topic.donts.isNotEmpty) ...[
            const SizedBox(height: AppConstants.spacingLg),
            const SectionHeader(title: "Don'ts"),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppConstants.spacingMd),
                child: Column(
                  children: topic.donts
                      .map(
                        (item) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Icon(
                                Icons.cancel_outlined,
                                size: 20,
                                color: AppColors.danger,
                              ),
                              const SizedBox(width: AppConstants.spacingSm),
                              Expanded(
                                child: Text(
                                  item,
                                  style: theme.textTheme.bodyLarge?.copyWith(
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                      .toList(),
                ),
              ),
            ),
          ],
          if (appState != null) ...[
            const SizedBox(height: AppConstants.spacingLg),
            SizedBox(
              height: 52,
              child: completed
                  ? OutlinedButton.icon(
                      onPressed: () => appState!.toggleTopicCompleted(topic.id),
                      icon: const Icon(Icons.check_circle),
                      label: const Text('Completed — Mark Unread'),
                    )
                  : FilledButton.icon(
                      onPressed: () => appState!.toggleTopicCompleted(topic.id),
                      icon: const Icon(Icons.check_circle_outline),
                      label: const Text('Mark as Completed'),
                    ),
            ),
          ],
          const SizedBox(height: AppConstants.spacingMd),
        ],
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(topic.category.label)),
      body: SafeArea(
        child: appState == null
            ? buildBody()
            : ListenableBuilder(
                listenable: appState!,
                builder: (context, _) => buildBody(),
              ),
      ),
    );
  }
}

class _MetaPill extends StatelessWidget {
  const _MetaPill({
    required this.icon,
    required this.label,
  });

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: AppColors.white.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: AppColors.tealLight),
          const SizedBox(width: 5),
          Text(
            label,
            style: const TextStyle(
              color: AppColors.white,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
