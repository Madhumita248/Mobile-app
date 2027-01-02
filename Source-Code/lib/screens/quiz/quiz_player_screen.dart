import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../models/gas_safety_quiz.dart';
import '../../theme/app_colors.dart';
import '../../widgets/section_header.dart';

/// Interactive multiple-choice runner for a [GasSafetyQuiz].
class QuizPlayerScreen extends StatefulWidget {
  const QuizPlayerScreen({
    super.key,
    required this.quiz,
    required this.onCompleted,
  });

  final GasSafetyQuiz quiz;
  final ValueChanged<int> onCompleted;

  @override
  State<QuizPlayerScreen> createState() => _QuizPlayerScreenState();
}

class _QuizPlayerScreenState extends State<QuizPlayerScreen> {
  int _currentIndex = 0;
  int? _selectedOption;
  int _score = 0;
  bool _finished = false;
  late List<int?> _selectedAnswers;

  @override
  void initState() {
    super.initState();
    _selectedAnswers = List<int?>.filled(widget.quiz.questions.length, null);
  }

  void _selectOption(int index) {
    if (_selectedOption != null) return;
    final question = widget.quiz.questions[_currentIndex];
    setState(() {
      _selectedOption = index;
      _selectedAnswers[_currentIndex] = index;
      if (index == question.correctIndex) {
        _score++;
      }
    });
  }

  void _nextQuestion() {
    if (_currentIndex + 1 < widget.quiz.questions.length) {
      setState(() {
        _currentIndex++;
        _selectedOption = null;
      });
    } else {
      widget.onCompleted(_score);
      setState(() => _finished = true);
    }
  }

  void _retake() {
    setState(() {
      _currentIndex = 0;
      _selectedOption = null;
      _score = 0;
      _finished = false;
      _selectedAnswers = List<int?>.filled(widget.quiz.questions.length, null);
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final total = widget.quiz.questions.length;

    return Scaffold(
      appBar: AppBar(title: Text(widget.quiz.title)),
      body: SafeArea(
        child: _finished
            ? _QuizResultView(
                quiz: widget.quiz,
                score: _score,
                total: total,
                selectedAnswers: _selectedAnswers,
                onRetake: _retake,
                onDone: () => Navigator.of(context).pop(),
              )
            : _buildQuestionView(theme, isDark, total),
      ),
    );
  }

  Widget _buildQuestionView(ThemeData theme, bool isDark, int total) {
    final question = widget.quiz.questions[_currentIndex];
    final answered = _selectedOption != null;
    final isCorrect = _selectedOption == question.correctIndex;
    final progress = (_currentIndex + 1) / total;

    return ListView(
      padding: const EdgeInsets.all(AppConstants.spacingMd),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Question ${_currentIndex + 1} of $total',
              style: theme.textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w700,
                color: AppColors.teal,
              ),
            ),
            Text(
              'Score: $_score',
              style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppConstants.spacingXs),
        ClipRRect(
          borderRadius: BorderRadius.circular(AppConstants.radiusSm),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 7,
            backgroundColor: isDark
                ? AppColors.white.withValues(alpha: 0.14)
                : AppColors.navy.withValues(alpha: 0.1),
            valueColor: const AlwaysStoppedAnimation<Color>(AppColors.teal),
          ),
        ),
        const SizedBox(height: AppConstants.spacingLg),
        Card(
          color: isDark ? AppColors.navyLight : AppColors.navy,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppConstants.radiusLg),
          ),
          child: Padding(
            padding: const EdgeInsets.all(AppConstants.spacingLg),
            child: Text(
              question.question,
              style: const TextStyle(
                color: AppColors.white,
                fontSize: 17,
                fontWeight: FontWeight.w700,
                height: 1.35,
              ),
            ),
          ),
        ),
        const SizedBox(height: AppConstants.spacingMd),
        for (int i = 0; i < question.options.length; i++) ...[
          _OptionTile(
            label: question.options[i],
            optionLetter: String.fromCharCode(65 + i),
            selected: _selectedOption == i,
            answered: answered,
            isCorrectOption: i == question.correctIndex,
            onTap: () => _selectOption(i),
          ),
          const SizedBox(height: AppConstants.spacingSm),
        ],
        if (answered) ...[
          const SizedBox(height: AppConstants.spacingXs),
          Card(
            color: isCorrect
                ? (isDark
                    ? AppColors.teal.withValues(alpha: 0.16)
                    : AppColors.tealSoft)
                : (isDark
                    ? AppColors.danger.withValues(alpha: 0.16)
                    : const Color(0xFFFEECEC)),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppConstants.radiusMd),
              side: BorderSide(
                color: (isCorrect ? AppColors.teal : AppColors.danger)
                    .withValues(alpha: 0.4),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(AppConstants.spacingMd),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    isCorrect ? Icons.check_circle : Icons.info_outline,
                    color: isCorrect ? AppColors.teal : AppColors.danger,
                  ),
                  const SizedBox(width: AppConstants.spacingSm),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          isCorrect ? 'Correct!' : 'Not quite right',
                          style: TextStyle(
                            fontWeight: FontWeight.w800,
                            color:
                                isCorrect ? AppColors.teal : AppColors.danger,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          question.explanation,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.textTheme.bodyLarge?.color,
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
          const SizedBox(height: AppConstants.spacingMd),
          SizedBox(
            height: 50,
            child: FilledButton.icon(
              onPressed: _nextQuestion,
              icon: Icon(
                _currentIndex + 1 < total
                    ? Icons.arrow_forward_rounded
                    : Icons.emoji_events_outlined,
              ),
              label: Text(
                _currentIndex + 1 < total ? 'Next Question' : 'See Results',
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _OptionTile extends StatelessWidget {
  const _OptionTile({
    required this.label,
    required this.optionLetter,
    required this.selected,
    required this.answered,
    required this.isCorrectOption,
    required this.onTap,
  });

  final String label;
  final String optionLetter;
  final bool selected;
  final bool answered;
  final bool isCorrectOption;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    Color? borderColor;
    IconData? trailingIcon;
    Color? iconColor;

    if (answered) {
      if (isCorrectOption) {
        borderColor = AppColors.teal;
        trailingIcon = Icons.check_circle;
        iconColor = AppColors.teal;
      } else if (selected) {
        borderColor = AppColors.danger;
        trailingIcon = Icons.cancel;
        iconColor = AppColors.danger;
      }
    }

    return Card(
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConstants.radiusMd),
        side: BorderSide(
          color: borderColor ?? theme.dividerColor.withValues(alpha: 0.4),
          width: borderColor != null ? 1.5 : 1,
        ),
      ),
      child: InkWell(
        onTap: answered ? null : onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.spacingMd),
          child: Row(
            children: [
              CircleAvatar(
                radius: 14,
                backgroundColor:
                    (borderColor ?? AppColors.navy).withValues(alpha: 0.14),
                child: Text(
                  optionLetter,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    color: borderColor ?? AppColors.navy,
                  ),
                ),
              ),
              const SizedBox(width: AppConstants.spacingSm),
              Expanded(
                child: Text(
                  label,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.textTheme.bodyLarge?.color,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                  ),
                ),
              ),
              if (trailingIcon != null) Icon(trailingIcon, color: iconColor),
            ],
          ),
        ),
      ),
    );
  }
}

class _QuizResultView extends StatelessWidget {
  const _QuizResultView({
    required this.quiz,
    required this.score,
    required this.total,
    required this.selectedAnswers,
    required this.onRetake,
    required this.onDone,
  });

  final GasSafetyQuiz quiz;
  final int score;
  final int total;
  final List<int?> selectedAnswers;
  final VoidCallback onRetake;
  final VoidCallback onDone;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final percent = ((score / total) * 100).round();
    final passed = percent >= 60;
    final incorrect = total - score;

    return ListView(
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
              children: [
                CircleAvatar(
                  radius: 34,
                  backgroundColor: (passed ? AppColors.teal : AppColors.orange)
                      .withValues(alpha: 0.2),
                  child: Icon(
                    passed ? Icons.emoji_events_outlined : Icons.refresh_rounded,
                    size: 36,
                    color: passed ? AppColors.tealLight : AppColors.orangeLight,
                  ),
                ),
                const SizedBox(height: AppConstants.spacingMd),
                const Text(
                  'Quiz Results',
                  style: TextStyle(
                    color: AppColors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'You scored $score out of $total ($percent%)',
                  style: TextStyle(
                    color: passed ? AppColors.tealLight : AppColors.orangeLight,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: AppConstants.spacingSm),
                Text(
                  passed
                      ? 'Great job! Review the answers below to reinforce what you learned.'
                      : 'Review the correct answers and explanations below, then retake the quiz.',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: AppColors.textSecondaryDark,
                    fontSize: 13,
                    height: 1.35,
                  ),
                ),
                const SizedBox(height: AppConstants.spacingMd),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _ScorePill(
                      icon: Icons.check_circle_outline,
                      label: '$score Correct',
                      color: AppColors.tealLight,
                    ),
                    const SizedBox(width: AppConstants.spacingSm),
                    _ScorePill(
                      icon: Icons.cancel_outlined,
                      label: '$incorrect Incorrect',
                      color: const Color(0xFFF87171),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppConstants.spacingLg),
        const SectionHeader(title: 'Answer Review & Explanations'),
        for (int i = 0; i < quiz.questions.length; i++) ...[
          _AnswerReviewCard(
            index: i,
            question: quiz.questions[i],
            selectedIndex: selectedAnswers[i],
          ),
          const SizedBox(height: AppConstants.spacingSm),
        ],
        const SizedBox(height: AppConstants.spacingSm),
        SizedBox(
          height: 50,
          child: FilledButton(
            onPressed: onDone,
            child: const Text('Back to Quizzes'),
          ),
        ),
        const SizedBox(height: AppConstants.spacingSm),
        SizedBox(
          height: 48,
          child: OutlinedButton.icon(
            onPressed: onRetake,
            icon: const Icon(Icons.replay_rounded),
            label: const Text('Retake Quiz'),
          ),
        ),
        const SizedBox(height: AppConstants.spacingSm),
      ],
    );
  }
}

class _ScorePill extends StatelessWidget {
  const _ScorePill({
    required this.icon,
    required this.label,
    required this.color,
  });

  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.white.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              color: AppColors.white,
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _AnswerReviewCard extends StatelessWidget {
  const _AnswerReviewCard({
    required this.index,
    required this.question,
    required this.selectedIndex,
  });

  final int index;
  final QuizQuestion question;
  final int? selectedIndex;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final isCorrect = selectedIndex == question.correctIndex;
    final accent = isCorrect ? AppColors.teal : AppColors.danger;
    final correctText = question.options[question.correctIndex];
    final selectedText =
        selectedIndex != null ? question.options[selectedIndex!] : 'No answer';

    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConstants.radiusMd),
        side: BorderSide(color: accent.withValues(alpha: 0.35)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.spacingMd),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  isCorrect ? Icons.check_circle : Icons.cancel,
                  color: accent,
                  size: 20,
                ),
                const SizedBox(width: 6),
                Text(
                  'Question ${index + 1}',
                  style: theme.textTheme.labelLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: accent,
                  ),
                ),
                const Spacer(),
                Text(
                  isCorrect ? 'Correct' : 'Incorrect',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: accent,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              question.question,
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
                height: 1.35,
              ),
            ),
            if (!isCorrect) ...[
              const SizedBox(height: 8),
              Text(
                'Your answer: $selectedText',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: AppColors.danger,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
            const SizedBox(height: 4),
            Text(
              'Correct answer: $correctText',
              style: theme.textTheme.bodySmall?.copyWith(
                color: AppColors.teal,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppConstants.spacingSm),
              decoration: BoxDecoration(
                color: isDark
                    ? AppColors.white.withValues(alpha: 0.06)
                    : AppColors.scaffoldLight,
                borderRadius: BorderRadius.circular(AppConstants.radiusSm),
              ),
              child: Text(
                question.explanation,
                style: theme.textTheme.bodySmall?.copyWith(
                  height: 1.35,
                  color: theme.textTheme.bodyLarge?.color,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
