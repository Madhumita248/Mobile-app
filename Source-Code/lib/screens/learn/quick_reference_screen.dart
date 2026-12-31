import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../models/emergency_step.dart';
import '../../models/quick_reference.dart';
import '../../providers/app_state.dart';
import '../../routes/app_routes.dart';
import '../../theme/app_colors.dart';
import '../../widgets/section_header.dart';

/// Concise single-page emergency safety pocket reference card.
class QuickReferenceScreen extends StatelessWidget {
  const QuickReferenceScreen({
    super.key,
    this.appState,
  });

  final AppState? appState;

  Future<void> _copyPocketCard(BuildContext context) async {
    await Clipboard.setData(const ClipboardData(text: kPocketReferenceText));
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Quick reference copied to clipboard.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final personalContact =
        appState?.userProfile.emergencyContact.trim() ?? '';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Quick Reference'),
        actions: [
          IconButton(
            tooltip: 'Copy reference card',
            icon: const Icon(Icons.copy_outlined),
            onPressed: () => _copyPocketCard(context),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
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
                        Icon(
                          Icons.bolt_rounded,
                          color: AppColors.orangeLight,
                          size: 22,
                        ),
                        SizedBox(width: 6),
                        Text(
                          'EMERGENCY POCKET CARD',
                          style: TextStyle(
                            color: AppColors.tealLight,
                            fontSize: 11.5,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.9,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppConstants.spacingSm),
                    const Text(
                      'SHUT • OPEN • NO SPARKS • EXIT • CALL',
                      style: TextStyle(
                        color: AppColors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        height: 1.3,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Keep this one-page summary handy for fast decisions during any gas leak.',
                      style: TextStyle(
                        color: AppColors.textSecondaryDark,
                        fontSize: 12.5,
                      ),
                    ),
                    if (personalContact.isNotEmpty) ...[
                      const SizedBox(height: AppConstants.spacingMd),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.white.withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.phone_outlined,
                              size: 14,
                              color: AppColors.tealLight,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              'My Emergency Contact: $personalContact',
                              style: const TextStyle(
                                color: AppColors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppConstants.spacingLg),
            const SectionHeader(title: 'Helpline Numbers'),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: AppConstants.spacingSm,
                mainAxisSpacing: AppConstants.spacingSm,
                mainAxisExtent: 82,
              ),
              itemCount: kEmergencyHelplines.length,
              itemBuilder: (context, index) {
                final line = kEmergencyHelplines[index];
                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          line.number,
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                            color: AppColors.orange,
                            height: 1.0,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          line.label,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: theme.textTheme.bodyLarge?.color,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: AppConstants.spacingLg),
            const SectionHeader(title: 'Flame Color Guide'),
            Card(
              child: Column(
                children: [
                  for (int i = 0; i < kFlameGuide.length; i++) ...[
                    if (i > 0) const Divider(),
                    ListTile(
                      leading: CircleAvatar(
                        radius: 16,
                        backgroundColor: (kFlameGuide[i].isSafe
                                ? AppColors.info
                                : (i == 1 ? AppColors.orange : AppColors.danger))
                            .withValues(alpha: 0.16),
                        child: Icon(
                          Icons.local_fire_department,
                          size: 18,
                          color: kFlameGuide[i].isSafe
                              ? AppColors.info
                              : (i == 1 ? AppColors.orange : AppColors.danger),
                        ),
                      ),
                      title: Text(
                        '${kFlameGuide[i].name} — ${kFlameGuide[i].status}',
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 13.5,
                        ),
                      ),
                      subtitle: Text(
                        kFlameGuide[i].action,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontSize: 12.5,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: AppConstants.spacingLg),
            const SectionHeader(title: 'Key Facts at a Glance'),
            Card(
              child: Column(
                children: [
                  for (int i = 0; i < kQuickSafetyFacts.length; i++) ...[
                    if (i > 0) const Divider(),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppConstants.spacingMd,
                        vertical: 12,
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: 112,
                            child: Text(
                              kQuickSafetyFacts[i].label,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  kQuickSafetyFacts[i].value,
                                  style: theme.textTheme.bodyLarge?.copyWith(
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  kQuickSafetyFacts[i].detail,
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    fontSize: 12.5,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: AppConstants.spacingLg),
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 48,
                    child: OutlinedButton(
                      onPressed: () => Navigator.of(context)
                          .pushNamed(AppRoutes.emergencyDosDonts),
                      child: const Text("Do's & Don'ts"),
                    ),
                  ),
                ),
                const SizedBox(width: AppConstants.spacingSm),
                Expanded(
                  child: SizedBox(
                    height: 48,
                    child: FilledButton(
                      onPressed: () => Navigator.of(context)
                          .pushNamed(AppRoutes.emergencyGuide),
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.danger,
                      ),
                      child: const Text('6-Step Guide'),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppConstants.spacingSm),
          ],
        ),
      ),
    );
  }
}
