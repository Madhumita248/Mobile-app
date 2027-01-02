import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../models/gas_safety_quiz.dart';
import '../../theme/app_colors.dart';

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

  void _selectOption(int index) {
    if (_selectedOption != null) return;
    final question = widget.quiz.questions[_currentIndex];
    setState(() {
      _selectedOption = index;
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
                    fontWeight:
                        selected ? FontWeight.w700 : FontWeight.w500,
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
    required this.onRetake,
    required this.onDone,
  });

  final GasSafetyQuiz quiz;
  final int score;
  final int total;
  final VoidCallback onRetake;
  final VoidCallback onDone;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final percent = ((score / total) * 100).round();
    final passed = percent >= 60;

    return Padding(
      padding: const EdgeInsets.all(AppConstants.spacingLg),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CircleAvatar(
            radius: 40,
            backgroundColor:
                (passed ? AppColors.teal : AppColors.orange)
                    .withValues(alpha: 0.16),
            child: Icon(
              passed ? Icons.emoji_events_outlined : Icons.refresh_rounded,
              size: 42,
              color: passed ? AppColors.teal : AppColors.orange,
            ),
          ),
          const SizedBox(height: AppConstants.spacingMd),
          Text(
            'Quiz Completed!',
            textAlign: TextAlign.center,
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: AppConstants.spacingXs),
          Text(
            'You scored $score out of $total ($percent%)',
            textAlign: TextAlign.center,
            style: theme.textTheme.titleMedium?.copyWith(
              color: passed ? AppColors.teal : AppColors.orange,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: AppConstants.spacingSm),
          Text(
            passed
                ? 'Great job! You have a strong grasp of ${quiz.title.toLowerCase()}.'
                : 'Review the explanations and retake the quiz to boost your score.',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium,
          ),
          const SizedBox(height: AppConstants.spacingLg),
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
        ],
      ),
    );
  }
}
