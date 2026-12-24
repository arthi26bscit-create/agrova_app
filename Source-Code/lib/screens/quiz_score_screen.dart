import 'package:flutter/material.dart';
import '../data/agrova_data.dart';
import '../theme/agrova_theme.dart';

class QuizScoreScreen extends StatefulWidget {
  final int score;
  final int total;
  final List<int?> selectedAnswers;
  final VoidCallback onPlayAgain;

  const QuizScoreScreen({
    super.key,
    required this.score,
    required this.total,
    required this.selectedAnswers,
    required this.onPlayAgain,
  });

  @override
  State<QuizScoreScreen> createState() => _QuizScoreScreenState();
}

class _QuizScoreScreenState extends State<QuizScoreScreen> {
  late final List<_ActivityItem> _activities;

  @override
  void initState() {
    super.initState();
    _activities = [
      _ActivityItem(
        title: 'Complete the Farming Quiz',
        subtitle: 'Finish all ${widget.total} multiple-choice questions',
        completed: true,
      ),
      _ActivityItem(
        title: 'Read about Pongal Festival',
        subtitle: 'Learn the four days and connection with farmers',
      ),
      _ActivityItem(
        title: 'Explore Farming Traditions',
        subtitle: 'Read ploughing, sowing, irrigation & harvesting',
      ),
      _ActivityItem(
        title: 'Browse Farming Images Gallery',
        subtitle: 'View photos of farmers, crops, fields & tools',
      ),
      _ActivityItem(
        title: 'Read Farming Facts',
        subtitle: 'Check out short facts about agriculture and nature',
      ),
      _ActivityItem(
        title: 'Explore Farming Categories',
        subtitle: 'Search and filter farming information by topic',
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final questions = AgrovaData.quizQuestions;
    final percent =
        widget.total == 0 ? 0 : ((widget.score / widget.total) * 100).round();
    final completedCount = _activities.where((a) => a.completed).length;

    return Scaffold(
      appBar: AppBar(title: const Text('Quiz Score')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AgrovaTheme.primaryGreen, AgrovaTheme.deepForestGreen],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(22),
            ),
            child: Column(
              children: [
                Icon(
                  percent >= 70
                      ? Icons.emoji_events_rounded
                      : Icons.eco_rounded,
                  size: 56,
                  color: const Color(0xFFFFD166),
                ),
                const SizedBox(height: 10),
                Text(
                  '${widget.score} / ${widget.total}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 34,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Total Marks: $percent%',
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  percent == 100
                      ? 'Outstanding! You answered every question correctly.'
                      : percent >= 70
                          ? 'Great job! You know your farming traditions well.'
                          : 'Good try! Review the correct answers below to learn more.',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 16),
                FilledButton.icon(
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: AgrovaTheme.deepForestGreen,
                  ),
                  onPressed: () {
                    Navigator.of(context).pop();
                    widget.onPlayAgain();
                  },
                  icon: const Icon(Icons.replay_rounded),
                  label: const Text('Play Again'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Completed Activities',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              Text(
                '$completedCount / ${_activities.length} done',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: AgrovaTheme.primaryGreen,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: _activities.isEmpty
                  ? 0
                  : completedCount / _activities.length,
              minHeight: 8,
            ),
          ),
          const SizedBox(height: 10),
          Card(
            child: Column(
              children: _activities.asMap().entries.map((entry) {
                final i = entry.key;
                final activity = entry.value;
                return Column(
                  children: [
                    CheckboxListTile(
                      value: activity.completed,
                      activeColor: AgrovaTheme.primaryGreen,
                      title: Text(
                        activity.title,
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          decoration: activity.completed
                              ? TextDecoration.lineThrough
                              : null,
                        ),
                      ),
                      subtitle: Text(activity.subtitle),
                      onChanged: (val) {
                        setState(() => activity.completed = val ?? false);
                      },
                    ),
                    if (i < _activities.length - 1) const Divider(height: 1),
                  ],
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Correct Answers Review',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 10),
          ...questions.asMap().entries.map((entry) {
            final idx = entry.key;
            final q = entry.value;
            final userChoice = idx < widget.selectedAnswers.length
                ? widget.selectedAnswers[idx]
                : null;
            final isCorrect = userChoice == q.correctIndex;
            final correctText = q.options[q.correctIndex];
            final userText =
                userChoice != null ? q.options[userChoice] : 'Not answered';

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
                            size: 20,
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
                      Text(
                        'Your answer: $userText',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: isCorrect
                              ? AgrovaTheme.primaryGreen
                              : const Color(0xFFB85D3B),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Correct answer: $correctText',
                        style: theme.textTheme.bodySmall?.copyWith(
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
        ],
      ),
    );
  }
}

class _ActivityItem {
  final String title;
  final String subtitle;
  bool completed;

  _ActivityItem({
    required this.title,
    required this.subtitle,
    this.completed = false,
  });
}
