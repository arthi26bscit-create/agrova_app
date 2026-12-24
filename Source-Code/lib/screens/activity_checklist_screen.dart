import 'package:flutter/material.dart';
import '../theme/agrova_theme.dart';

class ActivityChecklistScreen extends StatefulWidget {
  const ActivityChecklistScreen({super.key});

  @override
  State<ActivityChecklistScreen> createState() =>
      _ActivityChecklistScreenState();
}

class _ActivityChecklistScreenState extends State<ActivityChecklistScreen> {
  String _filter = 'All';

  final List<_ChecklistActivity> _activities = [
    _ChecklistActivity(
      title: 'Plant a seed in a small pot',
      description: 'Water it daily and watch it sprout over a week.',
      icon: Icons.spa_rounded,
    ),
    _ChecklistActivity(
      title: 'Learn about the wooden plough',
      description: 'Read how traditional kalappai ploughs prepare soil gently.',
      icon: Icons.agriculture_rounded,
    ),
    _ChecklistActivity(
      title: 'Make simple compost',
      description: 'Collect dry leaves and vegetable peels in a small pit or bin.',
      icon: Icons.recycling_rounded,
    ),
    _ChecklistActivity(
      title: 'Draw a traditional Pongal kolam',
      description: 'Use rice flour or chalk to create a simple harvest pattern.',
      icon: Icons.local_florist_rounded,
    ),
    _ChecklistActivity(
      title: 'Identify three native millets',
      description: 'Look up ragi, kambu, and thinai and note their uses.',
      icon: Icons.grain_rounded,
    ),
    _ChecklistActivity(
      title: 'Save rainwater once',
      description: 'Use collected rainwater to water plants at home.',
      icon: Icons.water_drop_rounded,
    ),
    _ChecklistActivity(
      title: 'Talk to a farmer or elder',
      description: 'Ask how farming was done in their village years ago.',
      icon: Icons.groups_rounded,
    ),
    _ChecklistActivity(
      title: 'Read about Mattu Pongal',
      description: 'Learn why farmers honor cows and oxen after the harvest.',
      icon: Icons.pets_rounded,
    ),
    _ChecklistActivity(
      title: 'Complete the Farming Quiz',
      description: 'Test your knowledge and review your score in the Quiz tab.',
      icon: Icons.quiz_rounded,
    ),
  ];

  void _resetAll() {
    setState(() {
      for (final a in _activities) {
        a.completed = false;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final completedCount = _activities.where((a) => a.completed).length;
    final total = _activities.length;
    final progress = total == 0 ? 0.0 : completedCount / total;

    final visible = _activities.where((a) {
      if (_filter == 'Completed') return a.completed;
      if (_filter == 'Pending') return !a.completed;
      return true;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Activity Checklist'),
        actions: [
          if (completedCount > 0)
            TextButton(
              onPressed: _resetAll,
              child: const Text('Reset'),
            ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AgrovaTheme.primaryGreen, AgrovaTheme.deepForestGreen],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.checklist_rounded,
                      color: Colors.white,
                      size: 28,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        '$completedCount of $total Completed',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    Text(
                      '${(progress * 100).round()}%',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 8,
                    backgroundColor: Colors.white.withValues(alpha: 0.25),
                    valueColor: const AlwaysStoppedAnimation<Color>(
                      Color(0xFFFFD166),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  completedCount == total
                      ? 'Well done! You completed every farming activity.'
                      : 'Tap any activity below to mark it as completed.',
                  style: const TextStyle(color: Colors.white70, fontSize: 13),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            children: ['All', 'Pending', 'Completed']
                .map(
                  (label) => ChoiceChip(
                    label: Text(label),
                    selected: _filter == label,
                    onSelected: (_) => setState(() => _filter = label),
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 12),
          if (visible.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 32),
              child: Center(
                child: Text(
                  _filter == 'Completed'
                      ? 'No completed activities yet. Start checking them off!'
                      : 'All activities are completed!',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            )
          else
            ...visible.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Card(
                  color: item.completed
                      ? AgrovaTheme.softSage.withValues(alpha: 0.7)
                      : theme.cardColor,
                  child: CheckboxListTile(
                    value: item.completed,
                    activeColor: AgrovaTheme.primaryGreen,
                    secondary: CircleAvatar(
                      backgroundColor: item.completed
                          ? AgrovaTheme.primaryGreen.withValues(alpha: 0.16)
                          : theme.colorScheme.secondaryContainer,
                      child: Icon(
                        item.icon,
                        color: item.completed
                            ? AgrovaTheme.primaryGreen
                            : AgrovaTheme.earthBrown,
                        size: 20,
                      ),
                    ),
                    title: Text(
                      item.title,
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        decoration:
                            item.completed ? TextDecoration.lineThrough : null,
                      ),
                    ),
                    subtitle: Text(item.description),
                    onChanged: (val) {
                      setState(() => item.completed = val ?? false);
                    },
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _ChecklistActivity {
  final String title;
  final String description;
  final IconData icon;
  bool completed;

  _ChecklistActivity({
    required this.title,
    required this.description,
    required this.icon,
    this.completed = false,
  });
}
