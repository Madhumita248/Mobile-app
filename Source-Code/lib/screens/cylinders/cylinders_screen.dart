import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../widgets/empty_state_card.dart';

/// Inventory and status tracking screen for LPG/gas cylinders.
class CylindersScreen extends StatelessWidget {
  const CylindersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(AppConstants.spacingMd),
      children: const [
        EmptyStateCard(
          icon: Icons.propane_tank_outlined,
          title: 'No Cylinders Added',
          message: 'Add your active and spare gas cylinders here to track levels and refill dates.',
        ),
      ],
    );
  }
}
