import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../models/emergency_dos_donts.dart';
import '../../routes/app_routes.dart';
import '../../theme/app_colors.dart';
import '../../widgets/section_header.dart';

/// Filter mode for viewing emergency safety DO's and DON'Ts.
enum _DosDontsFilter { all, dosOnly, dontsOnly }

/// High-contrast quick-reference page for emergency gas safety DO's and DON'Ts.
class EmergencyDosDontsScreen extends StatefulWidget {
  const EmergencyDosDontsScreen({super.key});

  @override
  State<EmergencyDosDontsScreen> createState() =>
      _EmergencyDosDontsScreenState();
}

class _EmergencyDosDontsScreenState extends State<EmergencyDosDontsScreen> {
  _DosDontsFilter _filter = _DosDontsFilter.all;

  List<EmergencyGuideline> get _visibleItems => switch (_filter) {
        _DosDontsFilter.all => kEmergencyGuidelines,
        _DosDontsFilter.dosOnly =>
          kEmergencyGuidelines.where((item) => item.isDo).toList(),
        _DosDontsFilter.dontsOnly =>
          kEmergencyGuidelines.where((item) => !item.isDo).toList(),
      };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final dosCount = kEmergencyGuidelines.where((item) => item.isDo).length;
    final dontsCount = kEmergencyGuidelines.where((item) => !item.isDo).length;
    final items = _visibleItems;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Emergency Do's & Don'ts"),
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
                        CircleAvatar(
                          radius: 22,
                          backgroundColor: AppColors.orange,
                          child: Icon(
                            Icons.rule_outlined,
                            color: AppColors.white,
                          ),
                        ),
                        SizedBox(width: AppConstants.spacingMd),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Quick Safety Reference',
                                style: TextStyle(
                                  color: AppColors.white,
                                  fontSize: 19,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              SizedBox(height: 2),
                              Text(
                                'Keep these life-saving actions clear during any gas emergency.',
                                style: TextStyle(
                                  color: AppColors.textSecondaryDark,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppConstants.spacingMd),
                    Row(
                      children: [
                        _CountBadge(
                          label: "$dosCount DO's",
                          color: AppColors.tealLight,
                          icon: Icons.check_circle_outline,
                        ),
                        const SizedBox(width: AppConstants.spacingSm),
                        _CountBadge(
                          label: "$dontsCount DON'Ts",
                          color: const Color(0xFFF87171),
                          icon: Icons.cancel_outlined,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppConstants.spacingMd),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: AppConstants.spacingSm),
                    child: ChoiceChip(
                      label: const Text('All'),
                      selected: _filter == _DosDontsFilter.all,
                      onSelected: (_) =>
                          setState(() => _filter = _DosDontsFilter.all),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: AppConstants.spacingSm),
                    child: ChoiceChip(
                      label: const Text("DO's"),
                      selected: _filter == _DosDontsFilter.dosOnly,
                      onSelected: (_) =>
                          setState(() => _filter = _DosDontsFilter.dosOnly),
                    ),
                  ),
                  ChoiceChip(
                    label: const Text("DON'Ts"),
                    selected: _filter == _DosDontsFilter.dontsOnly,
                    onSelected: (_) =>
                        setState(() => _filter = _DosDontsFilter.dontsOnly),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppConstants.spacingMd),
            SectionHeader(
              title: switch (_filter) {
                _DosDontsFilter.all => 'All Guidelines',
                _DosDontsFilter.dosOnly => "Critical DO's",
                _DosDontsFilter.dontsOnly => "Critical DON'Ts",
              },
              trailing: Text(
                '${items.length} ${items.length == 1 ? 'rule' : 'rules'}',
                style: theme.textTheme.bodyMedium?.copyWith(fontSize: 13),
              ),
            ),
            ...items.map((item) {
              final accent = item.isDo ? AppColors.teal : AppColors.danger;
              final tint = item.isDo
                  ? (isDark
                      ? AppColors.teal.withValues(alpha: 0.14)
                      : AppColors.tealSoft)
                  : (isDark
                      ? AppColors.danger.withValues(alpha: 0.14)
                      : const Color(0xFFFEECEC));

              return Padding(
                padding: const EdgeInsets.only(bottom: AppConstants.spacingSm),
                child: Card(
                  color: tint,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppConstants.radiusMd),
                    side: BorderSide(color: accent.withValues(alpha: 0.35)),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(AppConstants.spacingMd),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          item.isDo
                              ? Icons.check_circle
                              : Icons.cancel,
                          color: accent,
                          size: 24,
                        ),
                        const SizedBox(width: AppConstants.spacingSm),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Wrap(
                                spacing: 6,
                                runSpacing: 4,
                                crossAxisAlignment: WrapCrossAlignment.center,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 2,
                                    ),
                                    decoration: BoxDecoration(
                                      color: accent,
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Text(
                                      item.isDo ? 'DO' : "DON'T",
                                      style: const TextStyle(
                                        fontSize: 10.5,
                                        fontWeight: FontWeight.w800,
                                        color: AppColors.white,
                                      ),
                                    ),
                                  ),
                                  Text(
                                    item.category.label,
                                    style: theme.textTheme.bodyMedium?.copyWith(
                                      fontSize: 11.5,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Text(
                                item.title,
                                style: theme.textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 15,
                                ),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                item.reason,
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: theme.textTheme.bodyLarge?.color,
                                  fontSize: 13,
                                  height: 1.35,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
            const SizedBox(height: AppConstants.spacingMd),
            SizedBox(
              height: 50,
              child: FilledButton.icon(
                onPressed: () =>
                    Navigator.of(context).pushNamed(AppRoutes.emergencyGuide),
                icon: const Icon(Icons.emergency_outlined),
                label: const Text('Open 6-Step Emergency Guide'),
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.danger,
                ),
              ),
            ),
            const SizedBox(height: AppConstants.spacingSm),
          ],
        ),
      ),
    );
  }
}

class _CountBadge extends StatelessWidget {
  const _CountBadge({
    required this.label,
    required this.color,
    required this.icon,
  });

  final String label;
  final Color color;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.white.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: color),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              color: AppColors.white,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
