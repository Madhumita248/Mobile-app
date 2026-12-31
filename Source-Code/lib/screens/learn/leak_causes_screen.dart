import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../models/gas_leak_cause.dart';
import '../../theme/app_colors.dart';
import '../../widgets/section_header.dart';

/// Screen displaying common causes of gas leaks, warning signs, and prevention tips.
class LeakCausesScreen extends StatefulWidget {
  const LeakCausesScreen({super.key});

  @override
  State<LeakCausesScreen> createState() => _LeakCausesScreenState();
}

class _LeakCausesScreenState extends State<LeakCausesScreen> {
  LeakRiskLevel? _selectedRisk;

  List<GasLeakCause> get _filteredCauses {
    final filter = _selectedRisk;
    if (filter == null) return kGasLeakCauses;
    return kGasLeakCauses.where((cause) => cause.riskLevel == filter).toList();
  }

  Color _riskColor(LeakRiskLevel level) => switch (level) {
        LeakRiskLevel.high => AppColors.danger,
        LeakRiskLevel.medium => AppColors.orange,
        LeakRiskLevel.low => AppColors.teal,
      };

  IconData _categoryIcon(LeakCauseCategory category) => switch (category) {
        LeakCauseCategory.equipment => Icons.build_outlined,
        LeakCauseCategory.behavior => Icons.pan_tool_outlined,
        LeakCauseCategory.environment => Icons.water_drop_outlined,
      };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final causes = _filteredCauses;
    final highCount =
        kGasLeakCauses.where((c) => c.riskLevel == LeakRiskLevel.high).length;
    final mediumCount =
        kGasLeakCauses.where((c) => c.riskLevel == LeakRiskLevel.medium).length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Causes of Gas Leaks'),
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
                          backgroundColor: AppColors.danger,
                          child: Icon(
                            Icons.warning_amber_rounded,
                            color: AppColors.white,
                          ),
                        ),
                        SizedBox(width: AppConstants.spacingMd),
                        Expanded(
                          child: Text(
                            'Understand Leak Risks',
                            style: TextStyle(
                              color: AppColors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppConstants.spacingSm),
                    const Text(
                      'Most gas leaks come from preventable hose wear, loose fittings, or everyday cooking habits. Spot early signs before they escalate.',
                      style: TextStyle(
                        color: AppColors.textSecondaryDark,
                        fontSize: 13,
                        height: 1.45,
                      ),
                    ),
                    const SizedBox(height: AppConstants.spacingMd),
                    Row(
                      children: [
                        _RiskCounterPill(
                          label: 'High Risk',
                          count: highCount,
                          color: const Color(0xFFF87171),
                        ),
                        const SizedBox(width: AppConstants.spacingSm),
                        _RiskCounterPill(
                          label: 'Medium Risk',
                          count: mediumCount,
                          color: AppColors.orangeLight,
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
                      selected: _selectedRisk == null,
                      onSelected: (_) => setState(() => _selectedRisk = null),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: AppConstants.spacingSm),
                    child: ChoiceChip(
                      label: Text(LeakRiskLevel.high.label),
                      selected: _selectedRisk == LeakRiskLevel.high,
                      onSelected: (_) =>
                          setState(() => _selectedRisk = LeakRiskLevel.high),
                    ),
                  ),
                  ChoiceChip(
                    label: Text(LeakRiskLevel.medium.label),
                    selected: _selectedRisk == LeakRiskLevel.medium,
                    onSelected: (_) =>
                        setState(() => _selectedRisk = LeakRiskLevel.medium),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppConstants.spacingMd),
            SectionHeader(
              title: 'Common Causes',
              trailing: Text(
                '${causes.length} ${causes.length == 1 ? 'cause' : 'causes'}',
                style: theme.textTheme.bodyMedium?.copyWith(fontSize: 13),
              ),
            ),
            ...causes.map((cause) {
              final accent = _riskColor(cause.riskLevel);
              return Padding(
                padding: const EdgeInsets.only(bottom: AppConstants.spacingSm),
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(AppConstants.spacingMd),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CircleAvatar(
                              radius: 20,
                              backgroundColor: accent.withValues(alpha: 0.14),
                              child: Icon(
                                _categoryIcon(cause.category),
                                color: accent,
                                size: 20,
                              ),
                            ),
                            const SizedBox(width: AppConstants.spacingSm),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Wrap(
                                    spacing: 6,
                                    runSpacing: 4,
                                    crossAxisAlignment:
                                        WrapCrossAlignment.center,
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 8,
                                          vertical: 2,
                                        ),
                                        decoration: BoxDecoration(
                                          color: accent.withValues(alpha: 0.12),
                                          borderRadius:
                                              BorderRadius.circular(12),
                                        ),
                                        child: Text(
                                          cause.riskLevel.label,
                                          style: TextStyle(
                                            fontSize: 11,
                                            fontWeight: FontWeight.w700,
                                            color: accent,
                                          ),
                                        ),
                                      ),
                                      Text(
                                        cause.category.label,
                                        style: theme.textTheme.bodyMedium
                                            ?.copyWith(fontSize: 11),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    cause.title,
                                    style: theme.textTheme.titleMedium
                                        ?.copyWith(
                                      fontWeight: FontWeight.w700,
                                      fontSize: 15,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: AppConstants.spacingSm),
                        Text(
                          cause.summary,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.textTheme.bodyLarge?.color,
                            fontSize: 13,
                            height: 1.4,
                          ),
                        ),
                        const SizedBox(height: AppConstants.spacingSm),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: isDark
                                ? AppColors.surfaceVariantDark
                                : AppColors.scaffoldLight,
                            borderRadius:
                                BorderRadius.circular(AppConstants.radiusSm),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _CauseDetailLine(
                                icon: Icons.visibility_outlined,
                                iconColor: accent,
                                label: 'Warning sign: ',
                                text: cause.warningSign,
                              ),
                              const SizedBox(height: 6),
                              _CauseDetailLine(
                                icon: Icons.shield_outlined,
                                iconColor: AppColors.teal,
                                label: 'Prevention: ',
                                text: cause.preventionTip,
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
          ],
        ),
      ),
    );
  }
}

class _RiskCounterPill extends StatelessWidget {
  const _RiskCounterPill({
    required this.label,
    required this.count,
    required this.color,
  });

  final String label;
  final int count;
  final Color color;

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
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 6),
          Text(
            '$count $label',
            style: const TextStyle(
              color: AppColors.white,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _CauseDetailLine extends StatelessWidget {
  const _CauseDetailLine({
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.text,
  });

  final IconData icon;
  final Color iconColor;
  final String label;
  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 15, color: iconColor),
        const SizedBox(width: 6),
        Expanded(
          child: Text.rich(
            TextSpan(
              style: theme.textTheme.bodyMedium?.copyWith(
                fontSize: 12.5,
                height: 1.35,
                color: theme.textTheme.bodyLarge?.color,
              ),
              children: [
                TextSpan(
                  text: label,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                TextSpan(text: text),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
