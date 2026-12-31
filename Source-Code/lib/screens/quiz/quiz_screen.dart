import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../theme/app_colors.dart';
import '../../widgets/empty_state_card.dart';

/// Quiz tab where users will test and reinforce their gas safety knowledge.
class QuizScreen extends StatelessWidget {
  const QuizScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return ListView(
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
          ),
        ),
        const SizedBox(height: AppConstants.spacingLg),
        const EmptyStateCard(
          icon: Icons.quiz_outlined,
          title: 'Quizzes Coming Soon',
          message:
              'Interactive safety checks, scenario questions, and score tracking will appear here.',
        ),
      ],
    );
  }
}
