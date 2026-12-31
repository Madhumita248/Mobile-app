import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../models/safety_topic.dart';
import '../../theme/app_colors.dart';
import '../../widgets/section_header.dart';

/// Learning hub tab organizing GasGuard's safety guides and best practices.
class LearnScreen extends StatelessWidget {
  const LearnScreen({super.key});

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

    return ListView(
      padding: const EdgeInsets.all(AppConstants.spacingMd),
      children: [
        Card(
          color: isDark ? AppColors.navyLight : AppColors.navy,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppConstants.radiusLg),
          ),
          child: const Padding(
            padding: EdgeInsets.all(AppConstants.spacingLg),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 24,
                  backgroundColor: AppColors.teal,
                  child: Icon(Icons.menu_book_outlined, color: AppColors.white),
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
                        'Explore essential guides to keep your home and cylinders safe.',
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
          ),
        ),
        const SizedBox(height: AppConstants.spacingLg),
        SectionHeader(
          title: 'All Modules',
          trailing: Text(
            '${kSafetyTopics.length} topics',
            style: theme.textTheme.bodyMedium?.copyWith(fontSize: 13),
          ),
        ),
        ...kSafetyTopics.map((topic) {
          final accent = _priorityColor(topic.priority);
          return Padding(
            padding: const EdgeInsets.only(bottom: AppConstants.spacingSm),
            child: Card(
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: accent.withValues(alpha: 0.14),
                  child: Icon(_topicIcon(topic.category), color: accent),
                ),
                title: Text(
                  topic.title,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: Text(topic.subtitle),
                trailing: Text(
                  '${topic.readTimeMinutes}m',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: accent,
                  ),
                ),
              ),
            ),
          );
        }),
      ],
    );
  }
}
