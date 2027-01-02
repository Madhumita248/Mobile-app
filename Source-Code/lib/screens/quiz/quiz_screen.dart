import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../models/gas_safety_quiz.dart';
import '../../theme/app_colors.dart';
import '../../widgets/section_header.dart';
import 'quiz_player_screen.dart';

/// Quiz tab where users test and reinforce their gas safety knowledge.
class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  QuizCategory? _selectedCategory;
  final Map<String, int> _bestScores = {};

  List<GasSafetyQuiz> get _visibleQuizzes {
    final filter = _selectedCategory;
    if (filter == null) return kGasSafetyQuizzes;
    return kGasSafetyQuizzes
        .where((quiz) => quiz.category == filter)
        .toList();
  }

  void _openQuiz(GasSafetyQuiz quiz) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => QuizPlayerScreen(
          quiz: quiz,
          onCompleted: (score) {
            setState(() {
              final current = _bestScores[quiz.id];
              if (current == null || score > current) {
                _bestScores[quiz.id] = score;
              }
            });
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final quizzes = _visibleQuizzes;
    final completedCount = _bestScores.length;
    final totalQuizzes = kGasSafetyQuizzes.length;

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
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    CircleAvatar(
                      radius: 24,
                      backgroundColor: AppColors.orange,
                      child: Icon(Icons.quiz_outlined, color: AppColors.white),
                    ),
                    SizedBox(width: AppConstants.spacingMd),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Gas Safety Quizzes',
                            style: TextStyle(
                              color: AppColors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Practice real-world scenarios and build safer habits.',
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
                      '$completedCount of $totalQuizzes completed',
                      style: const TextStyle(
                        color: AppColors.tealLight,
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const Text(
                      'Offline ready',
                      style: TextStyle(
                        color: AppColors.textSecondaryDark,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                ClipRRect(
                  borderRadius: BorderRadius.circular(AppConstants.radiusSm),
                  child: LinearProgressIndicator(
                    value:
                        totalQuizzes == 0 ? 0 : completedCount / totalQuizzes,
                    minHeight: 7,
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
                  onSelected: (_) => setState(() => _selectedCategory = null),
                ),
              ),
              ...QuizCategory.values.map(
                (category) => Padding(
                  padding: const EdgeInsets.only(right: AppConstants.spacingSm),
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
          title: _selectedCategory?.label ?? 'Available Quizzes',
          trailing: Text(
            '${quizzes.length} ${quizzes.length == 1 ? 'quiz' : 'quizzes'}',
            style: theme.textTheme.bodyMedium?.copyWith(fontSize: 13),
          ),
        ),
        ...quizzes.map((quiz) {
          final bestScore = _bestScores[quiz.id];
          final totalQuestions = quiz.questions.length;

          return Padding(
            padding: const EdgeInsets.only(bottom: AppConstants.spacingSm),
            child: Card(
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: () => _openQuiz(quiz),
                child: Padding(
                  padding: const EdgeInsets.all(AppConstants.spacingMd),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        radius: 22,
                        backgroundColor: AppColors.orange.withValues(alpha: 0.14),
                        child: const Icon(
                          Icons.quiz_outlined,
                          color: AppColors.orange,
                        ),
                      ),
                      const SizedBox(width: AppConstants.spacingMd),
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
                                    color:
                                        AppColors.teal.withValues(alpha: 0.12),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Text(
                                    quiz.difficulty,
                                    style: const TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.teal,
                                    ),
                                  ),
                                ),
                                Text(
                                  '$totalQuestions questions',
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    fontSize: 11.5,
                                  ),
                                ),
                                if (bestScore != null)
                                  Text(
                                    'Best: $bestScore/$totalQuestions',
                                    style: const TextStyle(
                                      fontSize: 11.5,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.teal,
                                    ),
                                  ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Text(
                              quiz.title,
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w700,
                                fontSize: 15,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              quiz.description,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Icon(Icons.chevron_right),
                    ],
                  ),
                ),
              ),
            ),
          );
        }),
      ],
    );
  }
}
