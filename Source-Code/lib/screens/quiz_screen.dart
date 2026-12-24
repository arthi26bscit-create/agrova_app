import 'package:flutter/material.dart';
import '../data/agrova_data.dart';
import 'quiz_score_screen.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _index = 0;
  int? _selectedOption;
  int _score = 0;
  bool _finished = false;
  final List<int?> _selectedAnswers = List<int?>.filled(
    AgrovaData.quizQuestions.length,
    null,
  );

  void _selectOption(int optionIndex) {
    if (_selectedOption != null) return;
    final current = AgrovaData.quizQuestions[_index];
    setState(() {
      _selectedOption = optionIndex;
      _selectedAnswers[_index] = optionIndex;
      if (optionIndex == current.correctIndex) {
        _score++;
      }
    });
  }

  void _next() {
    if (_index + 1 >= AgrovaData.quizQuestions.length) {
      setState(() => _finished = true);
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => QuizScoreScreen(
            score: _score,
            total: AgrovaData.quizQuestions.length,
            selectedAnswers: List<int?>.from(_selectedAnswers),
            onPlayAgain: _restart,
          ),
        ),
      );
    } else {
      setState(() {
        _index++;
        _selectedOption = null;
      });
    }
  }

  void _restart() {
    setState(() {
      _index = 0;
      _selectedOption = null;
      _score = 0;
      _finished = false;
      for (var i = 0; i < _selectedAnswers.length; i++) {
        _selectedAnswers[i] = null;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final total = AgrovaData.quizQuestions.length;

    if (_finished) {
      return Scaffold(
        appBar: AppBar(title: const Text('Tradition Quiz')),
        body: Center(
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
                      onPressed: () => Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => QuizScoreScreen(
                            score: _score,
                            total: total,
                            selectedAnswers: List<int?>.from(_selectedAnswers),
                            onPlayAgain: _restart,
                          ),
                        ),
                      ),
                      icon: const Icon(Icons.fact_check_rounded),
                      label: const Text('View Score & Activities'),
                    ),
                    const SizedBox(height: 8),
                    TextButton.icon(
                      onPressed: _restart,
                      icon: const Icon(Icons.replay_rounded),
                      label: const Text('Play Again'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    }

    final question = AgrovaData.quizQuestions[_index];
    final answered = _selectedOption != null;

    return Scaffold(
      appBar: AppBar(title: const Text('Tradition Quiz')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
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
              Text(
                'Score: $_score',
                style: theme.textTheme.labelLarge,
              ),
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
            final isSelected = i == _selectedOption;

            Color? borderColor;
            Color? bgColor;
            if (answered) {
              if (isCorrect) {
                borderColor = const Color(0xFF2E6F40);
                bgColor = const Color(0xFF2E6F40).withValues(alpha: 0.12);
              } else if (isSelected) {
                borderColor = const Color(0xFFB85D3B);
                bgColor = const Color(0xFFB85D3B).withValues(alpha: 0.12);
              }
            }

            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Material(
                color: bgColor ?? theme.cardTheme.color,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                  side: BorderSide(
                    color: borderColor ?? theme.colorScheme.outlineVariant.withValues(alpha: 0.5),
                    width: (answered && (isCorrect || isSelected)) ? 1.8 : 1,
                  ),
                ),
                child: InkWell(
                  borderRadius: BorderRadius.circular(14),
                  onTap: () => _selectOption(i),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            text,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                            ),
                          ),
                        ),
                        if (answered && isCorrect)
                          const Icon(Icons.check_circle_rounded, color: Color(0xFF2E6F40)),
                        if (answered && isSelected && !isCorrect)
                          const Icon(Icons.cancel_rounded, color: Color(0xFFB85D3B)),
                      ],
                    ),
                  ),
                ),
              ),
            );
          }),
          if (answered) ...[
            const SizedBox(height: 12),
            Card(
              color: theme.colorScheme.primaryContainer.withValues(alpha: 0.5),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Text(
                  question.explanation,
                  style: theme.textTheme.bodyMedium?.copyWith(height: 1.45),
                ),
              ),
            ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: _next,
              child: Text(_index + 1 >= total ? 'See Results' : 'Next Question'),
            ),
          ],
        ],
      ),
    );
  }
}
