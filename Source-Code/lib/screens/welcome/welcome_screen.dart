import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../routes/app_routes.dart';
import '../../theme/app_colors.dart';
import '../../widgets/gasguard_logo.dart';
import '../../widgets/safety_illustration.dart';

/// Welcome onboarding entry screen with a safety illustration and primary CTA.
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(AppConstants.spacingLg),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight - AppConstants.spacingLg * 2,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: GasGuardLogoWordmark(onDark: isDark),
                    ),
                    const SizedBox(height: AppConstants.spacingLg),
                    Column(
                      children: [
                        const SafetyIllustration(size: 240),
                        const SizedBox(height: AppConstants.spacingLg),
                        Text(
                          'Smart Protection for\nEvery Cylinder',
                          textAlign: TextAlign.center,
                          style: theme.textTheme.headlineMedium?.copyWith(
                            fontWeight: FontWeight.w800,
                            height: 1.2,
                          ),
                        ),
                        const SizedBox(height: AppConstants.spacingSm),
                        Text(
                          'Monitor gas levels, track daily usage, and stay prepared with timely safety checks and alerts.',
                          textAlign: TextAlign.center,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontSize: 15,
                            height: 1.45,
                          ),
                        ),
                        const SizedBox(height: AppConstants.spacingLg),
                        const _FeatureHighlightRow(
                          icon: Icons.propane_tank_outlined,
                          color: AppColors.teal,
                          title: 'Live Cylinder Tracking',
                          subtitle: 'Keep active and spare levels clear at a glance.',
                        ),
                        const SizedBox(height: AppConstants.spacingSm),
                        const _FeatureHighlightRow(
                          icon: Icons.notifications_active_outlined,
                          color: AppColors.orange,
                          title: 'Proactive Safety Alerts',
                          subtitle: 'Get warned early about low gas or check reminders.',
                        ),
                      ],
                    ),
                    const SizedBox(height: AppConstants.spacingXl),
                    SizedBox(
                      height: 54,
                      child: FilledButton(
                        onPressed: () => Navigator.of(context)
                            .pushReplacementNamed(AppRoutes.home),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Get Started',
                              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                            ),
                            SizedBox(width: AppConstants.spacingSm),
                            Icon(Icons.arrow_forward_rounded, size: 20),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _FeatureHighlightRow extends StatelessWidget {
  const _FeatureHighlightRow({
    required this.icon,
    required this.color,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final Color color;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppConstants.spacingMd,
          vertical: 12,
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 20,
              backgroundColor: color.withValues(alpha: 0.14),
              child: Icon(icon, color: color, size: 20),
            ),
            const SizedBox(width: AppConstants.spacingMd),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: theme.textTheme.labelLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: theme.textTheme.bodyMedium?.copyWith(fontSize: 13),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
