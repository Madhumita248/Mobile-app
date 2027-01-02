import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../models/emergency_step.dart';
import '../../models/prevention_tip.dart';
import '../../routes/app_routes.dart';
import '../../theme/app_colors.dart';
import '../../widgets/section_header.dart';

/// Bundled gas safety guidance that remains available without a connection.
class OfflineHandbookScreen extends StatelessWidget {
  const OfflineHandbookScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(title: const Text('Offline Safety Handbook')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppConstants.spacingMd),
          children: [
            Card(
              color: isDark
                  ? AppColors.teal.withValues(alpha: 0.16)
                  : AppColors.tealSoft,
              child: const ListTile(
                leading: CircleAvatar(
                  backgroundColor: AppColors.teal,
                  child: Icon(Icons.offline_bolt_outlined, color: AppColors.white),
                ),
                title: Text(
                  'Available offline',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                subtitle: Text(
                  'This guidance is included in GasGuard. No connection or download is needed.',
                ),
              ),
            ),
            const SizedBox(height: AppConstants.spacingMd),
            Card(
              color: isDark
                  ? AppColors.danger.withValues(alpha: 0.16)
                  : const Color(0xFFFEECEC),
              child: const Padding(
                padding: EdgeInsets.all(AppConstants.spacingMd),
                child: Text(
                  'If you smell gas, hear hissing, or feel unwell, leave for fresh air '
                  'immediately. Do not delay your exit to finish these steps.',
                  style: TextStyle(fontWeight: FontWeight.w700, height: 1.4),
                ),
              ),
            ),
            const SizedBox(height: AppConstants.spacingMd),
            const SectionHeader(title: 'Suspected Leak: What to Do'),
            Card(
              child: Column(
                children: [
                  for (int i = 0; i < kEmergencySteps.length; i++) ...[
                    if (i > 0) const Divider(height: 1),
                    ListTile(
                      leading: CircleAvatar(
                        backgroundColor: AppColors.danger.withValues(alpha: 0.12),
                        child: Text(
                          '${kEmergencySteps[i].order}',
                          style: const TextStyle(
                            color: AppColors.danger,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      title: Text(
                        kEmergencySteps[i].title,
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      subtitle: Text(
                        '${kEmergencySteps[i].shortAction}\n${kEmergencySteps[i].detail}',
                      ),
                      isThreeLine: true,
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: AppConstants.spacingMd),
            const SectionHeader(title: 'Never Do These'),
            Card(
              child: Column(
                children: [
                  for (int i = 0; i < kEmergencyDonts.length; i++) ...[
                    if (i > 0) const Divider(height: 1),
                    ListTile(
                      leading: const Icon(
                        Icons.cancel_outlined,
                        color: AppColors.danger,
                      ),
                      title: Text(kEmergencyDonts[i]),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: AppConstants.spacingMd),
            const SectionHeader(title: 'Emergency Numbers'),
            Card(
              child: Column(
                children: [
                  for (int i = 0; i < kEmergencyHelplines.length; i++) ...[
                    if (i > 0) const Divider(height: 1),
                    ListTile(
                      leading: const Icon(
                        Icons.phone_in_talk_outlined,
                        color: AppColors.teal,
                      ),
                      title: Text(
                        kEmergencyHelplines[i].label,
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      subtitle: Text(kEmergencyHelplines[i].note),
                      trailing: Text(
                        kEmergencyHelplines[i].number,
                        style: const TextStyle(
                          color: AppColors.orange,
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: AppConstants.spacingSm),
            Text(
              'These numbers are listed for India; confirm emergency contacts for your area.',
              style: theme.textTheme.bodySmall,
            ),
            const SizedBox(height: AppConstants.spacingMd),
            const SectionHeader(title: 'Everyday Prevention'),
            for (final category in PreventionCategory.values) ...[
              Padding(
                padding: const EdgeInsets.only(
                  top: AppConstants.spacingSm,
                  bottom: AppConstants.spacingXs,
                ),
                child: Text(
                  category.label,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Card(
                child: Column(
                  children: [
                    for (final tip in kPreventionTips.where(
                      (tip) => tip.category == category,
                    ))
                      ListTile(
                        title: Text(
                          tip.title,
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                        subtitle: Text(tip.description),
                      ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: AppConstants.spacingMd),
            const SectionHeader(title: 'Before Using Gas Again'),
            Card(
              child: Column(
                children: [
                  for (int i = 0; i < kRecoveryChecklist.length; i++) ...[
                    if (i > 0) const Divider(height: 1),
                    ListTile(
                      leading: const Icon(
                        Icons.verified_outlined,
                        color: AppColors.teal,
                      ),
                      title: Text(kRecoveryChecklist[i]),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: AppConstants.spacingMd),
            FilledButton.icon(
              onPressed: () =>
                  Navigator.of(context).pushNamed(AppRoutes.emergencyGuide),
              icon: const Icon(Icons.emergency_outlined),
              label: const Text('Open Interactive Emergency Guide'),
              style: FilledButton.styleFrom(backgroundColor: AppColors.danger),
            ),
            const SizedBox(height: AppConstants.spacingSm),
          ],
        ),
      ),
    );
  }
}
