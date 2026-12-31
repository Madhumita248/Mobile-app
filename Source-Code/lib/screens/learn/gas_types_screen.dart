import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../models/gas_type_info.dart';
import '../../theme/app_colors.dart';
import '../../widgets/section_header.dart';

/// Educational guide explaining LPG, PNG, CNG, Biogas, and Carbon Monoxide.
class GasTypesScreen extends StatelessWidget {
  const GasTypesScreen({super.key});

  Color _densityColor(GasDensity density, bool isHazard) {
    if (isHazard) return AppColors.danger;
    return switch (density) {
      GasDensity.heavierThanAir => AppColors.orange,
      GasDensity.lighterThanAir => AppColors.teal,
      GasDensity.similarToAir => AppColors.danger,
    };
  }

  IconData _gasIcon(GasTypeInfo gas) {
    if (gas.isHazardOnly) return Icons.warning_amber_rounded;
    return switch (gas.id) {
      'lpg' => Icons.propane_tank_outlined,
      'png' => Icons.plumbing_outlined,
      'cng' => Icons.speed_outlined,
      'biogas' => Icons.eco_outlined,
      _ => Icons.local_fire_department_outlined,
    };
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Gas Types Guide'),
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
              child: const Padding(
                padding: EdgeInsets.all(AppConstants.spacingLg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 22,
                          backgroundColor: AppColors.orange,
                          child: Icon(
                            Icons.local_fire_department_outlined,
                            color: AppColors.white,
                          ),
                        ),
                        SizedBox(width: AppConstants.spacingMd),
                        Expanded(
                          child: Text(
                            'Know Your Gas',
                            style: TextStyle(
                              color: AppColors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: AppConstants.spacingSm),
                    Text(
                      'Different gases behave differently during a leak. LPG sinks near floors, while PNG and CNG rise toward ceilings.',
                      style: TextStyle(
                        color: AppColors.textSecondaryDark,
                        fontSize: 13,
                        height: 1.45,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppConstants.spacingLg),
            const SectionHeader(title: 'Quick Comparison'),
            Card(
              clipBehavior: Clip.antiAlias,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: DataTable(
                  headingRowColor: WidgetStatePropertyAll(
                    isDark ? AppColors.navyLight : const Color(0xFFEAF0F6),
                  ),
                  columns: const [
                    DataColumn(label: Text('Gas')),
                    DataColumn(label: Text('Density')),
                    DataColumn(label: Text('Supply')),
                  ],
                  rows: const [
                    DataRow(
                      cells: [
                        DataCell(Text('LPG', style: TextStyle(fontWeight: FontWeight.w700))),
                        DataCell(Text('Heavier (sinks)')),
                        DataCell(Text('Cylinders / tanks')),
                      ],
                    ),
                    DataRow(
                      cells: [
                        DataCell(Text('PNG', style: TextStyle(fontWeight: FontWeight.w700))),
                        DataCell(Text('Lighter (rises)')),
                        DataCell(Text('Piped network')),
                      ],
                    ),
                    DataRow(
                      cells: [
                        DataCell(Text('CNG', style: TextStyle(fontWeight: FontWeight.w700))),
                        DataCell(Text('Lighter (rises)')),
                        DataCell(Text('High-pressure tank')),
                      ],
                    ),
                    DataRow(
                      cells: [
                        DataCell(Text('Biogas', style: TextStyle(fontWeight: FontWeight.w700))),
                        DataCell(Text('Lighter (rises)')),
                        DataCell(Text('Digester / dome')),
                      ],
                    ),
                    DataRow(
                      cells: [
                        DataCell(Text('CO', style: TextStyle(fontWeight: FontWeight.w700))),
                        DataCell(Text('Similar to air')),
                        DataCell(Text('Hazard byproduct')),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppConstants.spacingLg),
            const SectionHeader(title: 'Detailed Profiles'),
            ...kGasTypeGuides.map((gas) {
              final accent = _densityColor(gas.density, gas.isHazardOnly);
              return Padding(
                padding: const EdgeInsets.only(bottom: AppConstants.spacingSm),
                child: Card(
                  clipBehavior: Clip.antiAlias,
                  child: Theme(
                    data: theme.copyWith(dividerColor: Colors.transparent),
                    child: ExpansionTile(
                      initiallyExpanded: gas.id == 'lpg',
                      leading: CircleAvatar(
                        backgroundColor: accent.withValues(alpha: 0.14),
                        child: Icon(_gasIcon(gas), color: accent),
                      ),
                      title: Text(
                        '${gas.code} — ${gas.name}',
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 15,
                        ),
                      ),
                      subtitle: Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Wrap(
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
                                color: accent.withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                gas.density.label,
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  color: accent,
                                ),
                              ),
                            ),
                            Text(
                              gas.density.behavior,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      childrenPadding: const EdgeInsets.fromLTRB(
                        AppConstants.spacingMd,
                        0,
                        AppConstants.spacingMd,
                        AppConstants.spacingMd,
                      ),
                      children: [
                        const Divider(),
                        const SizedBox(height: AppConstants.spacingSm),
                        _DetailRow(label: 'Composition', value: gas.composition),
                        _DetailRow(label: 'Odor', value: gas.odor),
                        _DetailRow(label: 'Common Uses', value: gas.commonUses),
                        _DetailRow(label: 'Storage / Supply', value: gas.storageMethod),
                        const SizedBox(height: AppConstants.spacingSm),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            'Safety Notes',
                            style: theme.textTheme.labelLarge?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        const SizedBox(height: 6),
                        ...gas.safetyNotes.map(
                          (note) => Padding(
                            padding: const EdgeInsets.only(bottom: 4),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(
                                  Icons.check_circle_outline,
                                  size: 16,
                                  color: accent,
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    note,
                                    style: theme.textTheme.bodyMedium?.copyWith(
                                      color: theme.textTheme.bodyLarge?.color,
                                      fontSize: 13,
                                      height: 1.35,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: AppConstants.spacingSm),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: isDark
                                ? accent.withValues(alpha: 0.14)
                                : accent.withValues(alpha: 0.08),
                            borderRadius: BorderRadius.circular(AppConstants.radiusSm),
                            border: Border.all(
                              color: accent.withValues(alpha: 0.3),
                            ),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(Icons.emergency_outlined, size: 18, color: accent),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  gas.emergencyAction,
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    color: theme.textTheme.bodyLarge?.color,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w500,
                                    height: 1.35,
                                  ),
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
          ],
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 112,
            child: Text(
              label,
              style: theme.textTheme.bodyMedium?.copyWith(
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: theme.textTheme.bodyLarge?.copyWith(
                fontSize: 13,
                height: 1.35,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
