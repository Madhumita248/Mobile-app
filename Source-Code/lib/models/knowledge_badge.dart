/// Defines a reward badge earned by completing gas safety knowledge challenges.
class KnowledgeBadge {
  const KnowledgeBadge({
    required this.id,
    required this.title,
    required this.description,
    this.requiredPoints = 0,
    this.requiredQuizzes = 0,
    this.requiresPerfectScore = false,
  });

  final String id;
  final String title;
  final String description;
  final int requiredPoints;
  final int requiredQuizzes;
  final bool requiresPerfectScore;

  /// Returns whether this badge is unlocked given current challenge progress.
  bool isUnlocked({
    required int totalPoints,
    required int completedQuizzes,
    required bool hasPerfectScore,
  }) {
    if (totalPoints < requiredPoints) return false;
    if (completedQuizzes < requiredQuizzes) return false;
    if (requiresPerfectScore && !hasPerfectScore) return false;
    return true;
  }
}

/// Calculates challenge points awarded for a quiz attempt.
int calculateQuizPoints({required int score, required int total}) {
  if (total <= 0) return 0;
  int points = score * 10;
  final ratio = score / total;
  if (ratio >= 0.6) {
    points += 25;
  }
  if (score == total) {
    points += 25;
  }
  return points;
}

/// Returns a short safety rank title based on total earned points.
String safetyRankForPoints(int points) {
  if (points >= 350) return 'GasGuard Champion';
  if (points >= 200) return 'Safety Pro';
  if (points >= 75) return 'Safety Aware';
  return 'Safety Novice';
}

/// Built-in badges users can earn by completing learning challenges.
const List<KnowledgeBadge> kKnowledgeBadges = [
  KnowledgeBadge(
    id: 'badge-first-steps',
    title: 'First Steps',
    description: 'Complete your first gas safety quiz.',
    requiredQuizzes: 1,
  ),
  KnowledgeBadge(
    id: 'badge-safety-starter',
    title: 'Safety Starter',
    description: 'Earn 100 challenge points.',
    requiredPoints: 100,
  ),
  KnowledgeBadge(
    id: 'badge-perfect-score',
    title: 'Perfect Score',
    description: 'Score 100% on any gas safety quiz.',
    requiresPerfectScore: true,
  ),
  KnowledgeBadge(
    id: 'badge-champion',
    title: 'GasGuard Champion',
    description: 'Complete all 4 gas safety quizzes.',
    requiredQuizzes: 4,
  ),
];
