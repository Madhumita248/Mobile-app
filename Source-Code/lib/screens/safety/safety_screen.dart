import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../routes/app_routes.dart';
import '../../theme/app_colors.dart';
import '../../widgets/section_header.dart';

/// Safety center hub linking emergency response, warning signs, and prevention guides.
class SafetyScreen extends StatelessWidget {
  const SafetyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return ListView(
      padding: const EdgeInsets.all(AppConstants.spacingMd),
      children: [
        Card(
          color: AppColors.danger,
          clipBehavior: Clip.antiAlias,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppConstants.radiusLg),
          ),
          child: InkWell(
            onTap: () =>
                Navigator.of(context).pushNamed(AppRoutes.emergencyGuide),
            child: const Padding(
              padding: EdgeInsets.all(AppConstants.spacingLg),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 26,
                    backgroundColor: AppColors.white,
                    child: Icon(
                      Icons.emergency_outlined,
                      color: AppColors.danger,
                      size: 28,
                    ),
                  ),
                  SizedBox(width: AppConstants.spacingMd),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Emergency Leak Guide',
                          style: TextStyle(
                            color: AppColors.white,
                            fontSize: 19,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Immediate 6-step action plan & helpline numbers.',
                          style: TextStyle(
                            color: AppColors.white,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(Icons.arrow_forward_rounded, color: AppColors.white),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: AppConstants.spacingLg),
        const SectionHeader(title: 'Safety Center'),
        Card(
          child: Column(
            children: [
              ListTile(
                leading: const Icon(
                  Icons.offline_bolt_outlined,
                  color: AppColors.teal,
                ),
                title: const Text(
                  'Offline Safety Handbook',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: const Text(
                  'Essential emergency and prevention guidance without internet',
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap: () =>
                    Navigator.of(context).pushNamed(AppRoutes.offlineHandbook),
              ),
              const Divider(),
              ListTile(
                leading: const Icon(
                  Icons.checklist_rounded,
                  color: AppColors.teal,
                ),
                title: const Text(
                  'Household Safety Checklist',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: const Text('Room-by-room audit with readiness score'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () =>
                    Navigator.of(context).pushNamed(AppRoutes.safetyChecklist),
              ),
              const Divider(),
              ListTile(
                leading: const Icon(
                  Icons.accessibility_new_outlined,
                  color: AppColors.navy,
                ),
                title: const Text(
                  'Accessibility Mode',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: const Text('Large text & simple emergency buttons'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () =>
                    Navigator.of(context).pushNamed(AppRoutes.accessibilityMode),
              ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.phone_in_talk_outlined, color: AppColors.teal),
                title: const Text(
                  'Emergency Contacts',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: const Text('Verified emergency services & gas providers'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () =>
                    Navigator.of(context).pushNamed(AppRoutes.emergencyContacts),
              ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.bolt_outlined, color: AppColors.orange),
                title: const Text(
                  'Quick Reference Card',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: const Text('One-page emergency pocket sheet & numbers'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () =>
                    Navigator.of(context).pushNamed(AppRoutes.quickReference),
              ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.rule_outlined, color: AppColors.danger),
                title: const Text(
                  "Emergency Do's & Don'ts",
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: const Text('Quick reference of critical emergency rules'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () =>
                    Navigator.of(context).pushNamed(AppRoutes.emergencyDosDonts),
              ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.visibility_outlined, color: AppColors.orange),
                title: const Text(
                  'Warning Signs',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: const Text('Illustrated odor, sound, flame & health clues'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () =>
                    Navigator.of(context).pushNamed(AppRoutes.warningSigns),
              ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.warning_amber_rounded, color: AppColors.danger),
                title: const Text(
                  'Causes of Gas Leaks',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: const Text('Common risks, signs, and prevention tips'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () =>
                    Navigator.of(context).pushNamed(AppRoutes.leakCauses),
              ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.verified_user_outlined, color: AppColors.teal),
                title: const Text(
                  'Prevention Guide',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: const Text('Daily, swap, monthly, and yearly safety checklist'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () =>
                    Navigator.of(context).pushNamed(AppRoutes.preventionGuide),
              ),
              const Divider(),
              ListTile(
                leading: Icon(
                  Icons.groups_outlined,
                  color: isDark ? AppColors.tealLight : AppColors.navy,
                ),
                title: const Text(
                  'Special Awareness',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: const Text('Simplified guides for kids, elderly, and workplaces'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () =>
                    Navigator.of(context).pushNamed(AppRoutes.specialAwareness),
              ),
              const Divider(),
              ListTile(
                leading: const Icon(
                  Icons.home_work_outlined,
                  color: AppColors.navy,
                ),
                title: const Text(
                  'Family Emergency Plan',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: const Text(
                  'Save family contacts and a meeting location',
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap: () =>
                    Navigator.of(context)
                        .pushNamed(AppRoutes.familyEmergencyPlan),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
