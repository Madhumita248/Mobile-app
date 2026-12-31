import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../models/learning_module.dart';
import '../../providers/app_state.dart';
import '../../theme/app_colors.dart';
import '../../widgets/section_header.dart';
import 'module_player_screen.dart';

/// Catalog screen organizing gas safety education into short interactive modules.
class LearningModulesScreen extends StatefulWidget {
  const LearningModulesScreen({
    super.key,
    required this.appState,
  });

  final AppState appState;

  @override
  State<LearningModulesScreen> createState() => _LearningModulesScreenState();
}

class _LearningModulesScreenState extends State<LearningModulesScreen> {
  ModuleDifficulty? _selectedDifficulty;

  List<LearningModule> get _filteredModules {
    final filter = _selectedDifficulty;
    if (filter == null) return kLearningModules;
    return kLearningModules.where((m) => m.difficulty == filter).toList();
  }

  IconData _moduleIcon(ModuleThemeKey key) => switch (key) {
        ModuleThemeKey.basics => Icons.local_fire_department_outlined,
        ModuleThemeKey.detection => Icons.sensors_outlined,
        ModuleThemeKey.prevention => Icons.verified_user_outlined,
        ModuleThemeKey.emergency => Icons.emergency_outlined,
      };

  Color _moduleColor(ModuleThemeKey key) => switch (key) {
        ModuleThemeKey.basics => AppColors.teal,
        ModuleThemeKey.detection => AppColors.orange,
        ModuleThemeKey.prevention => AppColors.info,
        ModuleThemeKey.emergency => AppColors.danger,
      };

  void _openModule(LearningModule module) {
    final firstIncomplete = module.lessons.indexWhere(
      (lesson) => !widget.appState.isLessonCompleted(lesson.id),
    );
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ModulePlayerScreen(
          module: module,
          appState: widget.appState,
          initialLessonIndex: firstIncomplete == -1 ? 0 : firstIncomplete,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Learning Modules'),
      ),
      body: ListenableBuilder(
        listenable: widget.appState,
        builder: (context, _) {
          final totalLessons = kLearningModules.fold<int>(
            0,
            (sum, module) => sum + module.lessonCount,
          );
          final completedLessons = widget.appState.completedLessonIds.length;
          final overallProgress =
              totalLessons == 0 ? 0.0 : completedLessons / totalLessons;
          final modules = _filteredModules;

          return SafeArea(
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
                                Icons.school_outlined,
                                color: AppColors.white,
                              ),
                            ),
                            SizedBox(width: AppConstants.spacingMd),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Short Interactive Courses',
                                    style: TextStyle(
                                      color: AppColors.white,
                                      fontSize: 19,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                  SizedBox(height: 2),
                                  Text(
                                    'Learn bite-sized lessons with instant quick checks.',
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
                            const Text(
                              'Overall Progress',
                              style: TextStyle(
                                color: AppColors.textSecondaryDark,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              '$completedLessons of $totalLessons lessons completed',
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
                            value: overallProgress,
                            minHeight: 6,
                            backgroundColor:
                                AppColors.white.withValues(alpha: 0.16),
                            valueColor: const AlwaysStoppedAnimation<Color>(
                              AppColors.orange,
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
                        padding:
                            const EdgeInsets.only(right: AppConstants.spacingSm),
                        child: ChoiceChip(
                          label: const Text('All'),
                          selected: _selectedDifficulty == null,
                          onSelected: (_) =>
                              setState(() => _selectedDifficulty = null),
                        ),
                      ),
                      ...ModuleDifficulty.values.map(
                        (difficulty) => Padding(
                          padding: const EdgeInsets.only(
                            right: AppConstants.spacingSm,
                          ),
                          child: ChoiceChip(
                            label: Text(difficulty.label),
                            selected: _selectedDifficulty == difficulty,
                            onSelected: (_) => setState(
                              () => _selectedDifficulty = difficulty,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppConstants.spacingMd),
                SectionHeader(
                  title: 'Available Modules',
                  trailing: Text(
                    '${modules.length} ${modules.length == 1 ? 'module' : 'modules'}',
                    style: theme.textTheme.bodyMedium?.copyWith(fontSize: 13),
                  ),
                ),
                ...modules.map((module) {
                  final accent = _moduleColor(module.themeKey);
                  final doneCount =
                      widget.appState.completedLessonsCountFor(module);
                  final isComplete = widget.appState.isModuleCompleted(module);
                  final moduleProgress = module.lessonCount == 0
                      ? 0.0
                      : doneCount / module.lessonCount;
                  final statusLabel = isComplete
                      ? 'Completed'
                      : (doneCount > 0 ? 'Continue' : 'Start');

                  return Padding(
                    padding:
                        const EdgeInsets.only(bottom: AppConstants.spacingSm),
                    child: Card(
                      clipBehavior: Clip.antiAlias,
                      child: InkWell(
                        onTap: () => _openModule(module),
                        child: Padding(
                          padding: const EdgeInsets.all(AppConstants.spacingMd),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CircleAvatar(
                                    radius: 22,
                                    backgroundColor:
                                        accent.withValues(alpha: 0.14),
                                    child: Icon(
                                      isComplete
                                          ? Icons.check_circle_outline
                                          : _moduleIcon(module.themeKey),
                                      color: isComplete
                                          ? AppColors.teal
                                          : accent,
                                    ),
                                  ),
                                  const SizedBox(
                                    width: AppConstants.spacingMd,
                                  ),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Wrap(
                                          spacing: 6,
                                          crossAxisAlignment:
                                              WrapCrossAlignment.center,
                                          children: [
                                            Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                horizontal: 8,
                                                vertical: 2,
                                              ),
                                              decoration: BoxDecoration(
                                                color: accent.withValues(
                                                  alpha: 0.12,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                              ),
                                              child: Text(
                                                module.difficulty.label,
                                                style: TextStyle(
                                                  fontSize: 10.5,
                                                  fontWeight: FontWeight.w700,
                                                  color: accent,
                                                ),
                                              ),
                                            ),
                                            Text(
                                              '${module.lessonCount} lessons • ${module.durationMinutes} min',
                                              style: theme.textTheme.bodyMedium
                                                  ?.copyWith(fontSize: 11.5),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 6),
                                        Text(
                                          module.title,
                                          style: theme.textTheme.titleMedium
                                              ?.copyWith(
                                            fontWeight: FontWeight.w700,
                                            fontSize: 16,
                                          ),
                                        ),
                                        const SizedBox(height: 3),
                                        Text(
                                          module.subtitle,
                                          style: theme.textTheme.bodyMedium
                                              ?.copyWith(fontSize: 13),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: AppConstants.spacingMd),
                              Row(
                                children: [
                                  Expanded(
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(
                                        AppConstants.radiusSm,
                                      ),
                                      child: LinearProgressIndicator(
                                        value: moduleProgress,
                                        minHeight: 6,
                                        backgroundColor: isDark
                                            ? AppColors.surfaceVariantDark
                                            : const Color(0xFFE5ECF3),
                                        valueColor:
                                            AlwaysStoppedAnimation<Color>(
                                          isComplete ? AppColors.teal : accent,
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: AppConstants.spacingSm),
                                  Text(
                                    '$doneCount/${module.lessonCount}',
                                    style: theme.textTheme.bodyMedium?.copyWith(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  const SizedBox(width: AppConstants.spacingSm),
                                  Text(
                                    statusLabel,
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                      color: isComplete
                                          ? AppColors.teal
                                          : AppColors.orange,
                                    ),
                                  ),
                                  const Icon(Icons.chevron_right, size: 18),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ],
            ),
          );
        },
      ),
    );
  }
}
