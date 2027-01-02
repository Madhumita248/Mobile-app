import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../models/gas_safety_quiz.dart';
import '../../models/knowledge_badge.dart';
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

  int get _totalPoints {
    int total = 0;
    for (final quiz in kGasSafetyQuizzes) {
      final score = _bestScores[quiz.id];
      if (score != null) {
        total += calculateQuizPoints(score: score, total: quiz.questions.length);
      }
    }
    return total;
  }

  bool get _hasPerfectScore {
    for (final quiz in kGasSafetyQuizzes) {
      if (_bestScores[quiz.id] == quiz.questions.length) {
        return true;
      }
    }
    return false;
  }

  IconData _badgeIcon(String badgeId) => switch (badgeId) {
        'badge-first-steps' => Icons.flag_outlined,
        'badge-safety-starter' => Icons.bolt_outlined,
        'badge-perfect-score' => Icons.star_outline,
        'badge-champion' => Icons.emoji_events_outlined,
        _ => Icons.workspace_premium_outlined,
      };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final quizzes = _visibleQuizzes;
    final completedCount = _bestScores.length;
    final totalQuizzes = kGasSafetyQuizzes.length;
    final totalPoints = _totalPoints;
    final hasPerfect = _hasPerfectScore;
    final rank = safetyRankForPoints(totalPoints);
    final unlockedCount = kKnowledgeBadges
        .where(
          (b) => b.isUnlocked(
            totalPoints: totalPoints,
            completedQuizzes: completedCount,
            hasPerfectScore: hasPerfect,
          ),
        )
        .length;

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
        Card(
          child: Padding(
            padding: const EdgeInsets.all(AppConstants.spacingMd),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const CircleAvatar(
                      radius: 20,
                      backgroundColor: AppColors.teal,
                      child: Icon(
                        Icons.workspace_premium_outlined,
                        color: AppColors.white,
                      ),
                    ),
                    const SizedBox(width: AppConstants.spacingSm),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Knowledge Challenge',
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          Text(
                            '$rank • $unlockedCount/${kKnowledgeBadges.length} badges',
                            style: theme.textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.orange.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Text(
                        '$totalPoints pts',
                        style: const TextStyle(
                          color: AppColors.orange,
                          fontWeight: FontWeight.w800,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppConstants.spacingSm),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      for (final badge in kKnowledgeBadges)
                        Builder(
                          builder: (context) {
                            final unlocked = badge.isUnlocked(
                              totalPoints: totalPoints,
                              completedQuizzes: completedCount,
                              hasPerfectScore: hasPerfect,
                            );
                            final accent =
                                unlocked ? AppColors.teal : theme.disabledColor;
                            return Padding(
                              padding: const EdgeInsets.only(
                                right: AppConstants.spacingSm,
                              ),
                              child: Chip(
                                avatar: Icon(
                                  _badgeIcon(badge.id),
                                  size: 16,
                                  color: accent,
                                ),
                                label: Text(
                                  badge.title,
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: unlocked
                                        ? FontWeight.w700
                                        : FontWeight.w500,
                                    color: unlocked
                                        ? AppColors.teal
                                        : theme.textTheme.bodySmall?.color,
                                  ),
                                ),
                                side: BorderSide(
                                  color: accent.withValues(alpha: 0.4),
                                ),
                                backgroundColor: unlocked
                                    ? AppColors.teal.withValues(alpha: 0.1)
                                    : null,
                              ),
                            );
                          },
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
                                    'Best: $bestScore/$totalQuestions • +${calculateQuizPoints(score: bestScore, total: totalQuestions)} pts',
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
