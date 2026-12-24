import 'package:flutter/material.dart';
import '../data/agrova_data.dart';
import '../theme/agrova_theme.dart';

class QuizScoreScreen extends StatelessWidget {
  final int score;
  final List<int?> userAnswers;
  final VoidCallback onRetry;

  const QuizScoreScreen({
    super.key,
    required this.score,
    required this.userAnswers,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final questions = AgrovaData.quizQuestions;
    final total = questions.length;
    final percentage = total == 0 ? 0 : ((score / total) * 100).round();
    final passed = percentage >= 60;

    return Scaffold(
      appBar: AppBar(title: const Text('Quiz Score')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
        children: [
          Card(
            color: passed
                ? theme.colorScheme.primaryContainer
                : theme.colorScheme.secondaryContainer,
            child: Padding(
              padding: const EdgeInsets.all(22),
              child: Column(
                children: [
                  Icon(
                    passed ? Icons.emoji_events_rounded : Icons.eco_rounded,
                    size: 56,
                    color: passed
                        ? const Color(0xFFC68B2C)
                        : AgrovaTheme.earthBrown,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Total Marks: $score / $total',
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '$percentage% Score',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: AgrovaTheme.deepForestGreen,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    score == total
                        ? 'Excellent! You answered every question correctly.'
                        : passed
                            ? 'Great job! Review the answers below to learn even more.'
                            : 'Good try! Check the correct answers below and try again.',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium?.copyWith(height: 1.4),
                  ),
                  const SizedBox(height: 18),
                  FilledButton.icon(
                    onPressed: () {
                      Navigator.of(context).pop();
                      onRetry();
                    },
                    icon: const Icon(Icons.replay_rounded),
                    label: const Text('Try Quiz Again'),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
          Text(
            'Answer Review',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 10),
          ...questions.asMap().entries.map((entry) {
            final idx = entry.key;
            final q = entry.value;
            final chosen = idx < userAnswers.length ? userAnswers[idx] : null;
            final isCorrect = chosen == q.correctIndex;

            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            isCorrect
                                ? Icons.check_circle_rounded
                                : Icons.cancel_rounded,
                            color: isCorrect
                                ? AgrovaTheme.primaryGreen
                                : const Color(0xFFB85D3B),
                            size: 22,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Q${idx + 1}. ${q.question}',
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      if (chosen != null)
                        Text(
                          'Your answer: ${q.options[chosen]}',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: isCorrect
                                ? AgrovaTheme.primaryGreen
                                : const Color(0xFFB85D3B),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      const SizedBox(height: 3),
                      Text(
                        'Correct answer: ${q.options[q.correctIndex]}',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: AgrovaTheme.deepForestGreen,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        q.explanation,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
          const SizedBox(height: 8),
          FilledButton.icon(
            onPressed: () {
              Navigator.of(context).pop();
              onRetry();
            },
            icon: const Icon(Icons.replay_rounded),
            label: const Text('Try Quiz Again'),
          ),
        ],
      ),
    );
  }
}
