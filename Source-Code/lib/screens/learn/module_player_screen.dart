import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../models/learning_module.dart';
import '../../providers/app_state.dart';
import '../../theme/app_colors.dart';

/// Interactive step-by-step player for completing lessons inside a [LearningModule].
class ModulePlayerScreen extends StatefulWidget {
  const ModulePlayerScreen({
    super.key,
    required this.module,
    required this.appState,
    this.initialLessonIndex = 0,
  });

  final LearningModule module;
  final AppState appState;
  final int initialLessonIndex;

  @override
  State<ModulePlayerScreen> createState() => _ModulePlayerScreenState();
}

class _ModulePlayerScreenState extends State<ModulePlayerScreen> {
  late int _currentIndex;
  final Map<String, int> _selectedOptions = <String, int>{};

  @override
  void initState() {
    super.initState();
    _currentIndex =
        widget.initialLessonIndex.clamp(0, widget.module.lessons.length - 1);
  }

  ModuleLesson get _lesson => widget.module.lessons[_currentIndex];

  bool get _isLastLesson => _currentIndex == widget.module.lessons.length - 1;

  void _selectOption(int index) {
    final lesson = _lesson;
    setState(() {
      _selectedOptions[lesson.id] = index;
    });
    if (index == lesson.correctIndex) {
      widget.appState.completeLesson(lesson.id);
    }
  }

  void _goNext() {
    widget.appState.completeLesson(_lesson.id);
    if (_isLastLesson) {
      _showCompletionDialog();
      return;
    }
    setState(() => _currentIndex++);
  }

  void _goPrevious() {
    if (_currentIndex == 0) return;
    setState(() => _currentIndex--);
  }

  Future<void> _showCompletionDialog() async {
    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          icon: const CircleAvatar(
            radius: 26,
            backgroundColor: AppColors.teal,
            child: Icon(Icons.verified_outlined, color: AppColors.white, size: 28),
          ),
          title: const Text('Module Completed!'),
          content: Text(
            'You finished all ${widget.module.lessonCount} lessons in "${widget.module.title}".',
            textAlign: TextAlign.center,
          ),
          actions: [
            FilledButton(
              onPressed: () {
                Navigator.of(dialogContext).pop();
                if (mounted) Navigator.of(context).pop();
              },
              child: const Text('Back to Modules'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final lesson = _lesson;
    final selected = _selectedOptions[lesson.id];
    final answered = selected != null;
    final isCorrect = selected == lesson.correctIndex;
    final progress = (_currentIndex + 1) / widget.module.lessonCount;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.module.title),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppConstants.spacingMd,
                AppConstants.spacingMd,
                AppConstants.spacingMd,
                AppConstants.spacingSm,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Lesson ${_currentIndex + 1} of ${widget.module.lessonCount}',
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: isDark ? AppColors.tealLight : AppColors.navy,
                        ),
                      ),
                      Text(
                        '${(progress * 100).round()}%',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: AppColors.orange,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(AppConstants.radiusSm),
                    child: LinearProgressIndicator(
                      value: progress,
                      minHeight: 7,
                      backgroundColor:
                          isDark ? AppColors.surfaceVariantDark : const Color(0xFFE2E8F0),
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        AppColors.teal,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(AppConstants.spacingMd),
                children: [
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(AppConstants.spacingLg),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 9,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: isDark
                                  ? AppColors.teal.withValues(alpha: 0.2)
                                  : AppColors.tealSoft,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              widget.module.difficulty.label,
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: isDark ? AppColors.tealLight : AppColors.teal,
                              ),
                            ),
                          ),
                          const SizedBox(height: AppConstants.spacingSm),
                          Text(
                            lesson.title,
                            style: theme.textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.w800,
                              fontSize: 21,
                            ),
                          ),
                          const SizedBox(height: AppConstants.spacingSm),
                          Text(
                            lesson.body,
                            style: theme.textTheme.bodyLarge?.copyWith(
                              fontSize: 15,
                              height: 1.5,
                            ),
                          ),
                          const SizedBox(height: AppConstants.spacingMd),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: isDark
                                  ? AppColors.orange.withValues(alpha: 0.16)
                                  : AppColors.orangeSoft,
                              borderRadius:
                                  BorderRadius.circular(AppConstants.radiusSm),
                              border: Border.all(
                                color: AppColors.orange.withValues(alpha: 0.35),
                              ),
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Icon(
                                  Icons.lightbulb_outline,
                                  color: AppColors.orange,
                                  size: 19,
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    lesson.keyPoint,
                                    style: theme.textTheme.bodyMedium?.copyWith(
                                      color: theme.textTheme.bodyLarge?.color,
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600,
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
                  const SizedBox(height: AppConstants.spacingMd),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(AppConstants.spacingMd),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Icon(
                                Icons.quiz_outlined,
                                color: AppColors.teal,
                                size: 20,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                'Quick Check',
                                style: theme.textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: AppConstants.spacingSm),
                          Text(
                            lesson.checkQuestion,
                            style: theme.textTheme.bodyLarge?.copyWith(
                              fontSize: 14.5,
                              fontWeight: FontWeight.w600,
                              height: 1.35,
                            ),
                          ),
                          const SizedBox(height: AppConstants.spacingSm),
                          for (int i = 0; i < lesson.options.length; i++)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 8),
                              child: _QuickCheckOptionTile(
                                label: lesson.options[i],
                                selected: selected == i,
                                isCorrectOption: i == lesson.correctIndex,
                                revealState: answered,
                                isDark: isDark,
                                onTap: () => _selectOption(i),
                              ),
                            ),
                          if (answered)
                            Container(
                              width: double.infinity,
                              margin: const EdgeInsets.only(top: 4),
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: (isCorrect ? AppColors.teal : AppColors.orange)
                                    .withValues(alpha: isDark ? 0.18 : 0.10),
                                borderRadius:
                                    BorderRadius.circular(AppConstants.radiusSm),
                                border: Border.all(
                                  color: (isCorrect ? AppColors.teal : AppColors.orange)
                                      .withValues(alpha: 0.35),
                                ),
                              ),
                              child: Text(
                                '${isCorrect ? 'Correct! ' : 'Try remembering: '}${lesson.explanation}',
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
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.all(AppConstants.spacingMd),
              decoration: BoxDecoration(
                color: isDark ? AppColors.surfaceDark : AppColors.white,
                border: Border(
                  top: BorderSide(
                    color: isDark ? AppColors.borderDark : AppColors.borderLight,
                  ),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 48,
                      child: OutlinedButton.icon(
                        onPressed: _currentIndex == 0 ? null : _goPrevious,
                        icon: const Icon(Icons.arrow_back, size: 18),
                        label: const Text('Previous'),
                      ),
                    ),
                  ),
                  const SizedBox(width: AppConstants.spacingSm),
                  Expanded(
                    flex: 2,
                    child: SizedBox(
                      height: 48,
                      child: FilledButton.icon(
                        onPressed: _goNext,
                        icon: Icon(
                          _isLastLesson
                              ? Icons.check_circle_outline
                              : Icons.arrow_forward,
                          size: 18,
                        ),
                        label: Text(
                          _isLastLesson ? 'Finish Module' : 'Next Lesson',
                        ),
                      ),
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

class _QuickCheckOptionTile extends StatelessWidget {
  const _QuickCheckOptionTile({
    required this.label,
    required this.selected,
    required this.isCorrectOption,
    required this.revealState,
    required this.isDark,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final bool isCorrectOption;
  final bool revealState;
  final bool isDark;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    Color borderColor = isDark ? AppColors.borderDark : AppColors.borderLight;
    Color fillColor = isDark ? AppColors.surfaceVariantDark : AppColors.scaffoldLight;
    IconData leadingIcon = Icons.radio_button_unchecked;
    Color iconColor = isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight;

    if (revealState) {
      if (isCorrectOption) {
        borderColor = AppColors.teal;
        fillColor = isDark
            ? AppColors.teal.withValues(alpha: 0.22)
            : AppColors.tealSoft;
        leadingIcon = Icons.check_circle;
        iconColor = AppColors.teal;
      } else if (selected) {
        borderColor = AppColors.danger;
        fillColor = isDark
            ? AppColors.danger.withValues(alpha: 0.22)
            : const Color(0xFFFEECEC);
        leadingIcon = Icons.cancel;
        iconColor = AppColors.danger;
      }
    }

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppConstants.radiusSm),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
        decoration: BoxDecoration(
          color: fillColor,
          borderRadius: BorderRadius.circular(AppConstants.radiusSm),
          border: Border.all(
            color: borderColor,
            width: selected || (revealState && isCorrectOption) ? 1.6 : 1,
          ),
        ),
        child: Row(
          children: [
            Icon(leadingIcon, size: 19, color: iconColor),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                label,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w500,
                    ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
