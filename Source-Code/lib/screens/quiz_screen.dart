import 'package:flutter/material.dart';
import '../data/agrova_data.dart';
import '../theme/agrova_theme.dart';
import 'quiz_score_screen.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  // Quiz state
  int _index = 0;
  int? _pendingOption;
  bool _submitted = false;
  int _score = 0;
  bool _finished = false;
  final List<int?> _userAnswers = [];

  // Farming activity checklist state
  final List<_ChecklistItem> _checklist = [
    _ChecklistItem(
      title: 'Plough and prepare the soil',
      subtitle: 'Loosen topsoil using a wooden plough or bullocks.',
    ),
    _ChecklistItem(
      title: 'Select healthy traditional seeds',
      subtitle: 'Pick native paddy, millet, or pulse seeds for the season.',
    ),
    _ChecklistItem(
      title: 'Sow seeds or transplant seedlings',
      subtitle: 'Plant in neat rows after the first monsoon rains.',
    ),
    _ChecklistItem(
      title: 'Check irrigation channels & tanks',
      subtitle: 'Ensure rainwater reaches every plot evenly.',
    ),
    _ChecklistItem(
      title: 'Add natural compost & remove weeds',
      subtitle: 'Use farm manure and leaves to nourish young plants.',
    ),
    _ChecklistItem(
      title: 'Harvest ripe crops with sickles',
      subtitle: 'Cut golden paddy or millets together with the village.',
    ),
    _ChecklistItem(
      title: 'Dry and store the grains safely',
      subtitle: 'Sun-dry the harvest and keep it in clean granaries.',
    ),
    _ChecklistItem(
      title: 'Celebrate harvest gratitude (Pongal)',
      subtitle: 'Thank the sun, rain, soil, and cattle for the harvest.',
    ),
  ];

  void _selectOption(int optionIndex) {
    if (_submitted) return;
    setState(() => _pendingOption = optionIndex);
  }

  void _submitAnswer() {
    if (_pendingOption == null || _submitted) return;
    final current = AgrovaData.quizQuestions[_index];
    setState(() {
      _submitted = true;
      _userAnswers.add(_pendingOption);
      if (_pendingOption == current.correctIndex) {
        _score++;
      }
    });
  }

  void _next() {
    if (_index + 1 >= AgrovaData.quizQuestions.length) {
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => QuizScoreScreen(
            score: _score,
            userAnswers: List<int?>.from(_userAnswers),
            onRetry: _restart,
          ),
        ),
      );
    } else {
      setState(() {
        _index++;
        _pendingOption = null;
        _submitted = false;
      });
    }
  }

  void _restart() {
    setState(() {
      _index = 0;
      _pendingOption = null;
      _submitted = false;
      _score = 0;
      _finished = false;
      _userAnswers.clear();
    });
  }

  void _resetChecklist() {
    setState(() {
      for (final item in _checklist) {
        item.done = false;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Quiz & Checklist'),
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.quiz_rounded), text: 'Quiz'),
              Tab(
                icon: Icon(Icons.checklist_rounded),
                text: 'Activity Checklist',
              ),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildQuizTab(context),
            _buildChecklistTab(context),
          ],
        ),
      ),
    );
  }

  Widget _buildQuizTab(BuildContext context) {
    final theme = Theme.of(context);
    final total = AgrovaData.quizQuestions.length;

    if (_finished) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(28),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    _score >= 4 ? Icons.emoji_events_rounded : Icons.eco_rounded,
                    size: 64,
                    color: const Color(0xFFC68B2C),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'You scored $_score / $total',
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _score == total
                        ? 'Amazing! You know your farming heritage well.'
                        : 'Great effort! Explore more traditions to deepen your knowledge.',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 22),
                  FilledButton.icon(
                    onPressed: _restart,
                    icon: const Icon(Icons.replay_rounded),
                    label: const Text('Play Again'),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    final question = AgrovaData.quizQuestions[_index];

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Question ${_index + 1} of $total',
              style: theme.textTheme.labelLarge?.copyWith(
                color: theme.colorScheme.primary,
                fontWeight: FontWeight.w700,
              ),
            ),
            Text('Score: $_score', style: theme.textTheme.labelLarge),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: (_index + 1) / total,
            minHeight: 8,
          ),
        ),
        const SizedBox(height: 20),
        Text(
          question.question,
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w700,
            height: 1.35,
          ),
        ),
        const SizedBox(height: 18),
        ...question.options.asMap().entries.map((entry) {
          final i = entry.key;
          final text = entry.value;
          final isCorrect = i == question.correctIndex;
          final isSelected = i == _pendingOption;

          Color? borderColor;
          Color? bgColor;
          if (_submitted) {
            if (isCorrect) {
              borderColor = AgrovaTheme.primaryGreen;
              bgColor = AgrovaTheme.primaryGreen.withValues(alpha: 0.12);
            } else if (isSelected) {
              borderColor = const Color(0xFFB85D3B);
              bgColor = const Color(0xFFB85D3B).withValues(alpha: 0.12);
            }
          } else if (isSelected) {
            borderColor = theme.colorScheme.primary;
            bgColor = theme.colorScheme.primaryContainer.withValues(alpha: 0.55);
          }

          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Material(
              color: bgColor ?? theme.cardTheme.color,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
                side: BorderSide(
                  color: borderColor ??
                      theme.colorScheme.outlineVariant.withValues(alpha: 0.6),
                  width: (isSelected || (_submitted && isCorrect)) ? 1.8 : 1,
                ),
              ),
              child: InkWell(
                borderRadius: BorderRadius.circular(14),
                onTap: () => _selectOption(i),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 13,
                        backgroundColor: isSelected
                            ? theme.colorScheme.primary
                            : AgrovaTheme.softSage,
                        child: Text(
                          String.fromCharCode(65 + i),
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: isSelected
                                ? Colors.white
                                : AgrovaTheme.deepForestGreen,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          text,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontWeight:
                                isSelected ? FontWeight.w700 : FontWeight.w500,
                          ),
                        ),
                      ),
                      if (_submitted && isCorrect)
                        const Icon(
                          Icons.check_circle_rounded,
                          color: AgrovaTheme.primaryGreen,
                        ),
                      if (_submitted && isSelected && !isCorrect)
                        const Icon(
                          Icons.cancel_rounded,
                          color: Color(0xFFB85D3B),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          );
        }),
        const SizedBox(height: 8),
        if (!_submitted)
          FilledButton.icon(
            onPressed: _pendingOption == null ? null : _submitAnswer,
            icon: const Icon(Icons.check_rounded),
            label: const Text('Submit Answer'),
          )
        else ...[
          Card(
            color: theme.colorScheme.primaryContainer.withValues(alpha: 0.55),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Correct Answer: ${question.options[question.correctIndex]}',
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                      color: AgrovaTheme.deepForestGreen,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    question.explanation,
                    style: theme.textTheme.bodyMedium?.copyWith(height: 1.45),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          FilledButton(
            onPressed: _next,
            child: Text(_index + 1 >= total ? 'See Results' : 'Next Question'),
          ),
        ],
      ],
    );
  }

  Widget _buildChecklistTab(BuildContext context) {
    final theme = Theme.of(context);
    final completed = _checklist.where((item) => item.done).length;
    final total = _checklist.length;
    final progress = total == 0 ? 0.0 : completed / total;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
      children: [
        Card(
          color: theme.colorScheme.primaryContainer,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.agriculture_rounded,
                      color: AgrovaTheme.primaryGreen,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Farming Activity Progress',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    Text(
                      '$completed / $total',
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                        color: AgrovaTheme.deepForestGreen,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 8,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  completed == total
                      ? 'Great job! You completed all traditional farming steps.'
                      : 'Check off each farming step as you learn about it.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onPrimaryContainer,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        ..._checklist.map(
          (item) => Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Card(
              child: CheckboxListTile(
                value: item.done,
                activeColor: AgrovaTheme.primaryGreen,
                onChanged: (value) {
                  setState(() => item.done = value ?? false);
                },
                title: Text(
                  item.title,
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    decoration: item.done ? TextDecoration.lineThrough : null,
                  ),
                ),
                subtitle: Text(item.subtitle),
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        if (completed > 0)
          OutlinedButton.icon(
            onPressed: _resetChecklist,
            icon: const Icon(Icons.refresh_rounded),
            label: const Text('Reset Checklist'),
          ),
      ],
    );
  }
}

class _ChecklistItem {
  final String title;
  final String subtitle;
  bool done;

  _ChecklistItem({
    required this.title,
    required this.subtitle,
    this.done = false,
  });
}
