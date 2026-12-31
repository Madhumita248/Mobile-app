import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../widgets/empty_state_card.dart';

/// Historical gas consumption and cylinder refill log screen.
class UsageHistoryScreen extends StatelessWidget {
  const UsageHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Usage History'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppConstants.spacingMd),
        children: const [
          EmptyStateCard(
            icon: Icons.history_outlined,
            title: 'No Usage Records Yet',
            message: 'Logged consumption entries and cylinder refills will appear here.',
          ),
        ],
      ),
    );
  }
}
