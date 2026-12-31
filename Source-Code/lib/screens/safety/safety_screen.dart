import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../widgets/empty_state_card.dart';

/// Safety protocols, inspection checklists, and emergency contact hub.
class SafetyScreen extends StatelessWidget {
  const SafetyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(AppConstants.spacingMd),
      children: const [
        EmptyStateCard(
          icon: Icons.health_and_safety_outlined,
          title: 'Safety Center',
          message: 'Emergency procedures, leak checklists, and emergency contacts will live here.',
        ),
      ],
    );
  }
}
