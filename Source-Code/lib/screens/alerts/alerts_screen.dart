import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../widgets/empty_state_card.dart';

/// Alert feed for leak warnings, low-level notices, and inspection reminders.
class AlertsScreen extends StatelessWidget {
  const AlertsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(AppConstants.spacingMd),
      children: const [
        EmptyStateCard(
          icon: Icons.notifications_none_outlined,
          title: 'No Active Alerts',
          message: 'Gas leak warnings, low-cylinder alerts, and safety reminders will be listed here.',
        ),
      ],
    );
  }
}
