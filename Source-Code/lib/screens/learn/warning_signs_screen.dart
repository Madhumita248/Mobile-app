import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../models/warning_sign.dart';
import '../../theme/app_colors.dart';
import '../../widgets/section_header.dart';
import '../../widgets/warning_sign_illustration.dart';

/// Illustrated guide helping users spot gas leak warning signs early.
class WarningSignsScreen extends StatefulWidget {
  const WarningSignsScreen({super.key});

  @override
  State<WarningSignsScreen> createState() => _WarningSignsScreenState();
}

class _WarningSignsScreenState extends State<WarningSignsScreen> {
  WarningUrgency? _selectedUrgency;

  List<GasWarningSign> get _filteredSigns {
    final filter = _selectedUrgency;
    if (filter == null) return kGasWarningSigns;
    return kGasWarningSigns.where((sign) => sign.urgency == filter).toList();
  }

  Color _urgencyColor(WarningUrgency urgency) => switch (urgency) {
        WarningUrgency.immediate => AppColors.danger,
        WarningUrgency.inspectSoon => AppColors.orange,
      };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final signs = _filteredSigns;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Warning Signs'),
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
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 24,
                      backgroundColor: AppColors.orange,
                      child: Icon(
                        Icons.visibility_outlined,
                        color: AppColors.white,
                      ),
                    ),
                    SizedBox(width: AppConstants.spacingMd),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Spot the Signs Early',
                            style: TextStyle(
                              color: AppColors.white,
                              fontSize: 19,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Learn the sensory, visual, and health clues that signal a gas leak or unsafe flame.',
                            style: TextStyle(
                              color: AppColors.textSecondaryDark,
                              fontSize: 13,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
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
                      selected: _selectedUrgency == null,
                      onSelected: (_) => setState(() => _selectedUrgency = null),
                    ),
                  ),
                  ...WarningUrgency.values.map(
                    (urgency) => Padding(
                      padding: const EdgeInsets.only(right: AppConstants.spacingSm),
                      child: ChoiceChip(
                        label: Text(urgency.label),
                        selected: _selectedUrgency == urgency,
                        onSelected: (_) =>
                            setState(() => _selectedUrgency = urgency),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppConstants.spacingMd),
            SectionHeader(
              title: 'Illustrated Signs',
              trailing: Text(
                '${signs.length} ${signs.length == 1 ? 'sign' : 'signs'}',
                style: theme.textTheme.bodyMedium?.copyWith(fontSize: 13),
              ),
            ),
            ...signs.map((sign) {
              final accent = _urgencyColor(sign.urgency);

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
                            WarningSignIllustration(
                              visual: sign.visual,
                              size: 84,
                            ),
                            const SizedBox(width: AppConstants.spacingMd),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 3,
                                    ),
                                    decoration: BoxDecoration(
                                      color: accent.withValues(alpha: 0.12),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Text(
                                      sign.urgency.label,
                                      style: TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.w700,
                                        color: accent,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    sign.title,
                                    style: theme.textTheme.titleMedium?.copyWith(
                                      fontWeight: FontWeight.w700,
                                      fontSize: 16,
                                    ),
                                  ),
                                  const SizedBox(height: 3),
                                  Text(
                                    sign.subtitle,
                                    style: theme.textTheme.bodyMedium?.copyWith(
                                      fontSize: 13,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: AppConstants.spacingSm),
                        Text(
                          sign.explanation,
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
                                ? accent.withValues(alpha: 0.14)
                                : accent.withValues(alpha: 0.08),
                            borderRadius:
                                BorderRadius.circular(AppConstants.radiusSm),
                            border: Border.all(
                              color: accent.withValues(alpha: 0.28),
                            ),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(Icons.bolt_outlined, size: 16, color: accent),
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
                                      const TextSpan(
                                        text: 'What to do: ',
                                        style: TextStyle(
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      TextSpan(text: sign.whatToDo),
                                    ],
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
            const SizedBox(height: AppConstants.spacingXs),
            Card(
              color: isDark
                  ? AppColors.teal.withValues(alpha: 0.16)
                  : AppColors.tealSoft,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppConstants.radiusMd),
                side: BorderSide(color: AppColors.teal.withValues(alpha: 0.35)),
              ),
              child: const Padding(
                padding: EdgeInsets.all(AppConstants.spacingMd),
                child: Row(
                  children: [
                    Icon(Icons.no_flash_outlined, color: AppColors.teal),
                    SizedBox(width: AppConstants.spacingSm),
                    Expanded(
                      child: Text(
                        'Safety rule: Never check for a gas leak using a match, lighter, or electric switch.',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
