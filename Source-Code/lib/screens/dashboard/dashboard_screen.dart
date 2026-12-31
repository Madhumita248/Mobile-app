import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../models/gas_status.dart';
import '../../routes/app_routes.dart';
import '../../theme/app_theme.dart';
import '../../widgets/empty_state_card.dart';
import '../../widgets/section_header.dart';

/// Overview screen summarizing gas safety status and quick actions.
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({
    super.key,
    required this.onNavigateTab,
  });

  final ValueChanged<int> onNavigateTab;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    const currentStatus = GasSafetyLevel.safe;

    return ListView(
      padding: const EdgeInsets.all(AppConstants.spacingMd),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(AppConstants.spacingLg),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 26,
                  backgroundColor: AppTheme.safeColor.withValues(alpha: 0.14),
                  child: const Icon(
                    Icons.shield_outlined,
                    color: AppTheme.safeColor,
                    size: 28,
                  ),
                ),
                const SizedBox(width: AppConstants.spacingMd),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Status: ${currentStatus.label}',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: AppConstants.spacingXs),
                      Text(
                        currentStatus.summary,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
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
        const SectionHeader(title: 'Quick Actions'),
        Wrap(
          spacing: AppConstants.spacingSm,
          runSpacing: AppConstants.spacingSm,
          children: [
            ActionChip(
              avatar: const Icon(Icons.propane_tank_outlined, size: 18),
              label: const Text('Manage Cylinders'),
              onPressed: () => onNavigateTab(1),
            ),
            ActionChip(
              avatar: const Icon(Icons.notifications_outlined, size: 18),
              label: const Text('View Alerts'),
              onPressed: () => onNavigateTab(2),
            ),
            ActionChip(
              avatar: const Icon(Icons.history_outlined, size: 18),
              label: const Text('Usage History'),
              onPressed: () => Navigator.of(context).pushNamed(AppRoutes.usageHistory),
            ),
            ActionChip(
              avatar: const Icon(Icons.health_and_safety_outlined, size: 18),
              label: const Text('Safety Guide'),
              onPressed: () => onNavigateTab(3),
            ),
          ],
        ),
        const SizedBox(height: AppConstants.spacingLg),
        const SectionHeader(title: 'Recent Activity'),
        const EmptyStateCard(
          icon: Icons.monitor_heart_outlined,
          title: 'Monitoring Ready',
          message: 'Cylinder readings, refill estimates, and leak alerts will appear here.',
        ),
      ],
    );
  }
}
