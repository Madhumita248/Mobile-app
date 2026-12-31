import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../models/emergency_step.dart';
import '../../providers/app_state.dart';
import '../../routes/app_routes.dart';
import '../../theme/app_colors.dart';
import '../../widgets/section_header.dart';

/// Action-oriented emergency guide for immediate steps during a suspected gas leak.
class EmergencyGuideScreen extends StatefulWidget {
  const EmergencyGuideScreen({
    super.key,
    this.appState,
  });

  final AppState? appState;

  @override
  State<EmergencyGuideScreen> createState() => _EmergencyGuideScreenState();
}

class _EmergencyGuideScreenState extends State<EmergencyGuideScreen> {
  final Set<int> _completedOrders = <int>{};

  IconData _stepIcon(EmergencyStepIcon icon) => switch (icon) {
        EmergencyStepIcon.flameOff => Icons.local_fire_department_outlined,
        EmergencyStepIcon.valveOff => Icons.power_settings_new_outlined,
        EmergencyStepIcon.ventilate => Icons.air_outlined,
        EmergencyStepIcon.noSparks => Icons.no_flash_outlined,
        EmergencyStepIcon.evacuate => Icons.directions_run_outlined,
        EmergencyStepIcon.callHelp => Icons.phone_in_talk_outlined,
      };

  void _toggleStep(int order) {
    setState(() {
      if (!_completedOrders.add(order)) {
        _completedOrders.remove(order);
      }
    });
  }

  void _resetSteps() {
    setState(_completedOrders.clear);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final personalEmergencyContact =
        widget.appState?.userProfile.emergencyContact.trim() ?? '';
    final completedCount = _completedOrders.length;
    final totalSteps = kEmergencySteps.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Emergency Guide'),
        backgroundColor: AppColors.danger,
        foregroundColor: AppColors.white,
        actions: [
          if (completedCount > 0)
            IconButton(
              tooltip: 'Reset checklist',
              icon: const Icon(Icons.restart_alt),
              onPressed: _resetSteps,
            ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppConstants.spacingMd),
          children: [
            Card(
              color: isDark ? const Color(0xFF451414) : const Color(0xFFFEECEC),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppConstants.radiusLg),
                side: BorderSide(color: AppColors.danger.withValues(alpha: 0.5)),
              ),
              child: Padding(
                padding: const EdgeInsets.all(AppConstants.spacingLg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const CircleAvatar(
                          radius: 22,
                          backgroundColor: AppColors.danger,
                          child: Icon(
                            Icons.warning_amber_rounded,
                            color: AppColors.white,
                            size: 26,
                          ),
                        ),
                        const SizedBox(width: AppConstants.spacingMd),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Suspected Gas Leak?',
                                style: theme.textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.w800,
                                  color: isDark
                                      ? const Color(0xFFFECACA)
                                      : const Color(0xFF991B1B),
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'Stay calm and follow these 6 steps immediately.',
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: theme.textTheme.bodyLarge?.color,
                                  fontWeight: FontWeight.w600,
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
                        Text(
                          'Action Progress',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          '$completedCount of $totalSteps done',
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w800,
                            color: AppColors.danger,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(AppConstants.radiusSm),
                      child: LinearProgressIndicator(
                        value: totalSteps == 0 ? 0 : completedCount / totalSteps,
                        minHeight: 6,
                        backgroundColor: AppColors.danger.withValues(alpha: 0.18),
                        valueColor: const AlwaysStoppedAnimation<Color>(
                          AppColors.danger,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppConstants.spacingLg),
            const SectionHeader(title: 'First 60 Seconds — Action Steps'),
            ...kEmergencySteps.map((step) {
              final done = _completedOrders.contains(step.order);
              return Padding(
                padding: const EdgeInsets.only(bottom: AppConstants.spacingSm),
                child: Card(
                  clipBehavior: Clip.antiAlias,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppConstants.radiusMd),
                    side: BorderSide(
                      color: done
                          ? AppColors.teal
                          : (isDark ? AppColors.borderDark : AppColors.borderLight),
                      width: done ? 1.6 : 1,
                    ),
                  ),
                  child: InkWell(
                    onTap: () => _toggleStep(step.order),
                    child: Padding(
                      padding: const EdgeInsets.all(AppConstants.spacingMd),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CircleAvatar(
                            radius: 19,
                            backgroundColor: done
                                ? AppColors.teal
                                : AppColors.danger.withValues(alpha: 0.14),
                            child: done
                                ? const Icon(
                                    Icons.check,
                                    color: AppColors.white,
                                    size: 20,
                                  )
                                : Text(
                                    '${step.order}',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w800,
                                      color: AppColors.danger,
                                    ),
                                  ),
                          ),
                          const SizedBox(width: AppConstants.spacingMd),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        step.title,
                                        style: theme.textTheme.titleMedium?.copyWith(
                                          fontWeight: FontWeight.w700,
                                          fontSize: 15,
                                          decoration: done
                                              ? TextDecoration.lineThrough
                                              : null,
                                        ),
                                      ),
                                    ),
                                    Icon(
                                      _stepIcon(step.icon),
                                      size: 18,
                                      color: done ? AppColors.teal : AppColors.orange,
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  step.shortAction,
                                  style: theme.textTheme.bodyLarge?.copyWith(
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  step.detail,
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    fontSize: 12.5,
                                    height: 1.38,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }),
            const SizedBox(height: AppConstants.spacingMd),
            SectionHeader(
              title: 'Never Do These',
              trailing: TextButton(
                onPressed: () => Navigator.of(context)
                    .pushNamed(AppRoutes.emergencyDosDonts),
                child: const Text("Full Do's & Don'ts"),
              ),
            ),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppConstants.spacingMd),
                child: Column(
                  children: [
                    for (int i = 0; i < kEmergencyDonts.length; i++) ...[
                      if (i > 0) const SizedBox(height: AppConstants.spacingSm),
                      Row(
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
                              kEmergencyDonts[i],
                              style: theme.textTheme.bodyLarge?.copyWith(
                                fontSize: 13.5,
                                height: 1.35,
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
            const SizedBox(height: AppConstants.spacingLg),
            SectionHeader(
              title: 'Emergency Helplines',
              trailing: TextButton(
                onPressed: () => Navigator.of(context)
                    .pushNamed(AppRoutes.emergencyContacts),
                child: const Text('Full Directory'),
              ),
            ),
            Card(
              child: Column(
                children: [
                  if (personalEmergencyContact.isNotEmpty) ...[
                    ListTile(
                      leading: const CircleAvatar(
                        backgroundColor: AppColors.teal,
                        child: Icon(Icons.person_outline, color: AppColors.white),
                      ),
                      title: const Text(
                        'Your Emergency Contact',
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                      subtitle: const Text('Saved in your GasGuard profile'),
                      trailing: Text(
                        personalEmergencyContact,
                        style: const TextStyle(
                          fontWeight: FontWeight.w800,
                          color: AppColors.teal,
                          fontSize: 14,
                        ),
                      ),
                    ),
                    const Divider(),
                  ],
                  for (int i = 0; i < kEmergencyHelplines.length; i++) ...[
                    if (i > 0) const Divider(),
                    ListTile(
                      leading: CircleAvatar(
                        backgroundColor: AppColors.navy.withValues(
                          alpha: isDark ? 0.65 : 0.08,
                        ),
                        child: Icon(
                          Icons.phone_outlined,
                          color: isDark ? AppColors.tealLight : AppColors.navy,
                        ),
                      ),
                      title: Text(
                        kEmergencyHelplines[i].label,
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      subtitle: Text(
                        kEmergencyHelplines[i].note,
                        style: theme.textTheme.bodyMedium?.copyWith(fontSize: 12),
                      ),
                      trailing: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.orange.withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          kEmergencyHelplines[i].number,
                          style: const TextStyle(
                            color: AppColors.orange,
                            fontWeight: FontWeight.w800,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: AppConstants.spacingLg),
            const SectionHeader(title: 'Before Re-Entering'),
            Card(
              color: isDark
                  ? AppColors.teal.withValues(alpha: 0.14)
                  : AppColors.tealSoft,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppConstants.radiusMd),
                side: BorderSide(color: AppColors.teal.withValues(alpha: 0.35)),
              ),
              child: Padding(
                padding: const EdgeInsets.all(AppConstants.spacingMd),
                child: Column(
                  children: [
                    for (int i = 0; i < kRecoveryChecklist.length; i++) ...[
                      if (i > 0) const SizedBox(height: AppConstants.spacingSm),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.verified_outlined,
                            size: 18,
                            color: isDark ? AppColors.tealLight : AppColors.teal,
                          ),
                          const SizedBox(width: AppConstants.spacingSm),
                          Expanded(
                            child: Text(
                              kRecoveryChecklist[i],
                              style: theme.textTheme.bodyLarge?.copyWith(
                                fontSize: 13.5,
                                height: 1.35,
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
            const SizedBox(height: AppConstants.spacingMd),
          ],
        ),
      ),
    );
  }
}
