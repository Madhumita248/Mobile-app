import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../models/gas_myth.dart';
import '../../theme/app_colors.dart';
import '../../widgets/section_header.dart';

/// Interactive myth-busting screen where users guess Myth or Reality and reveal facts.
class MythVsRealityScreen extends StatefulWidget {
  const MythVsRealityScreen({super.key});

  @override
  State<MythVsRealityScreen> createState() => _MythVsRealityScreenState();
}

class _MythVsRealityScreenState extends State<MythVsRealityScreen> {
  MythCategory? _selectedCategory;

  /// Maps myth ID to the user's guess: `true` for Myth, `false` for Reality.
  final Map<String, bool> _answers = <String, bool>{};

  List<GasMyth> get _filteredMyths {
    final filter = _selectedCategory;
    if (filter == null) return kGasMyths;
    return kGasMyths.where((myth) => myth.category == filter).toList();
  }

  int get _correctCount {
    var count = 0;
    for (final myth in kGasMyths) {
      final guess = _answers[myth.id];
      if (guess != null && guess == myth.isMyth) {
        count++;
      }
    }
    return count;
  }

  void _answer(GasMyth myth, bool guessedMyth) {
    setState(() {
      _answers[myth.id] = guessedMyth;
    });
  }

  void _resetAll() {
    setState(_answers.clear);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Myth vs Reality cards reset.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final myths = _filteredMyths;
    final answeredCount = _answers.length;
    final totalCount = kGasMyths.length;
    final progress = totalCount == 0 ? 0.0 : answeredCount / totalCount;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Myth vs Reality'),
        actions: [
          IconButton(
            tooltip: 'Reset cards',
            icon: const Icon(Icons.restart_alt),
            onPressed: _resetAll,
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
                        CircleAvatar(
                          radius: 22,
                          backgroundColor: AppColors.orange,
                          child: Icon(
                            Icons.fact_check_outlined,
                            color: AppColors.white,
                          ),
                        ),
                        SizedBox(width: AppConstants.spacingMd),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Bust Gas Myths',
                                style: TextStyle(
                                  color: AppColors.white,
                                  fontSize: 19,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              SizedBox(height: 2),
                              Text(
                                'Tap Myth or Reality to reveal the verified safety fact.',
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
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '$answeredCount of $totalCount revealed',
                          style: const TextStyle(
                            color: AppColors.textSecondaryDark,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          '$_correctCount correct',
                          style: const TextStyle(
                            color: AppColors.tealLight,
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    ClipRRect(
                      borderRadius:
                          BorderRadius.circular(AppConstants.radiusSm),
                      child: LinearProgressIndicator(
                        value: progress,
                        minHeight: 6,
                        backgroundColor: AppColors.white.withValues(alpha: 0.16),
                        valueColor: const AlwaysStoppedAnimation<Color>(
                          AppColors.tealLight,
                        ),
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
                      selected: _selectedCategory == null,
                      onSelected: (_) =>
                          setState(() => _selectedCategory = null),
                    ),
                  ),
                  ...MythCategory.values.map(
                    (category) => Padding(
                      padding:
                          const EdgeInsets.only(right: AppConstants.spacingSm),
                      child: ChoiceChip(
                        label: Text(category.label),
                        selected: _selectedCategory == category,
                        onSelected: (_) =>
                            setState(() => _selectedCategory = category),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppConstants.spacingMd),
            SectionHeader(
              title: 'Statements',
              trailing: Text(
                '${myths.length} ${myths.length == 1 ? 'card' : 'cards'}',
                style: theme.textTheme.bodyMedium?.copyWith(fontSize: 13),
              ),
            ),
            ...myths.map(
              (myth) => Padding(
                padding: const EdgeInsets.only(bottom: AppConstants.spacingSm),
                child: _MythCard(
                  myth: myth,
                  guess: _answers[myth.id],
                  isDark: isDark,
                  onGuess: (guessedMyth) => _answer(myth, guessedMyth),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MythCard extends StatelessWidget {
  const _MythCard({
    required this.myth,
    required this.guess,
    required this.isDark,
    required this.onGuess,
  });

  final GasMyth myth;
  final bool? guess;
  final bool isDark;
  final ValueChanged<bool> onGuess;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final revealed = guess != null;
    final guessedRight = revealed && guess == myth.isMyth;
    final verdictColor = myth.isMyth ? AppColors.danger : AppColors.teal;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.spacingMd),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: isDark
                        ? AppColors.surfaceVariantDark
                        : const Color(0xFFEAF0F6),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    myth.category.label,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const Spacer(),
                if (revealed)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: verdictColor.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      myth.verdictLabel,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                        color: verdictColor,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: AppConstants.spacingSm),
            Text(
              '“${myth.statement}”',
              style: theme.textTheme.titleMedium?.copyWith(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                height: 1.35,
              ),
            ),
            const SizedBox(height: AppConstants.spacingMd),
            if (!revealed)
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => onGuess(true),
                      icon: const Icon(Icons.close, size: 18),
                      label: const Text('Myth'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.danger,
                        side: const BorderSide(color: AppColors.danger),
                      ),
                    ),
                  ),
                  const SizedBox(width: AppConstants.spacingSm),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => onGuess(false),
                      icon: const Icon(Icons.check, size: 18),
                      label: const Text('Reality'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.teal,
                        side: const BorderSide(color: AppColors.teal),
                      ),
                    ),
                  ),
                ],
              )
            else
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: isDark
                      ? verdictColor.withValues(alpha: 0.14)
                      : verdictColor.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(AppConstants.radiusSm),
                  border: Border.all(
                    color: verdictColor.withValues(alpha: 0.3),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          guessedRight
                              ? Icons.check_circle_outline
                              : Icons.info_outline,
                          size: 17,
                          color: guessedRight
                              ? AppColors.teal
                              : AppColors.orange,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          guessedRight
                              ? 'Correct! This is a ${myth.verdictLabel}.'
                              : 'Not quite — this is a ${myth.verdictLabel}.',
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w700,
                            color: guessedRight
                                ? AppColors.teal
                                : AppColors.orange,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      myth.reality,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.textTheme.bodyLarge?.color,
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
    );
  }
}
