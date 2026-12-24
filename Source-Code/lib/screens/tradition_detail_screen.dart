import 'package:flutter/material.dart';
import '../models/tradition_models.dart';

class TraditionDetailScreen extends StatefulWidget {
  final FarmingTradition tradition;
  final bool isSaved;
  final VoidCallback onToggleSave;

  const TraditionDetailScreen({
    super.key,
    required this.tradition,
    required this.isSaved,
    required this.onToggleSave,
  });

  @override
  State<TraditionDetailScreen> createState() => _TraditionDetailScreenState();
}

class _TraditionDetailScreenState extends State<TraditionDetailScreen> {
  late bool _saved;

  @override
  void initState() {
    super.initState();
    _saved = widget.isSaved;
  }

  void _handleSave() {
    setState(() => _saved = !_saved);
    widget.onToggleSave();
  }

  @override
  Widget build(BuildContext context) {
    final t = widget.tradition;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(t.category),
        actions: [
          IconButton(
            tooltip: _saved ? 'Remove bookmark' : 'Save tradition',
            onPressed: _handleSave,
            icon: Icon(
              _saved ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
              color: _saved ? t.accentColor : null,
            ),
          ),
          const SizedBox(width: 6),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(22),
            child: Container(
              height: t.imagePath != null ? 210 : null,
              color: t.accentColor,
              child: Stack(
                fit: t.imagePath != null ? StackFit.expand : StackFit.loose,
                children: [
                  if (t.imagePath != null) ...[
                    Image.asset(
                      t.imagePath!,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => const SizedBox.shrink(),
                    ),
                    DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.black.withValues(alpha: 0.1),
                            Colors.black.withValues(alpha: 0.72),
                          ],
                        ),
                      ),
                    ),
                  ],
                  Padding(
                    padding: const EdgeInsets.all(22),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        if (t.imagePath == null) ...[
                          Icon(t.icon, size: 42, color: Colors.white),
                          const SizedBox(height: 14),
                        ],
                        Text(
                          t.title,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.4,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 12,
                          runSpacing: 6,
                          children: [
                            _HeaderInfo(icon: Icons.location_on_outlined, text: t.region),
                            _HeaderInfo(icon: Icons.calendar_today_outlined, text: t.season),
                            _HeaderInfo(icon: Icons.schedule_rounded, text: '${t.readMinutes} min read'),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'About This Practice',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          Text(
            t.description,
            style: theme.textTheme.bodyLarge?.copyWith(height: 1.55),
          ),
          const SizedBox(height: 22),
          Text(
            'How It Is Done',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 10),
          ...t.keySteps.asMap().entries.map(
                (entry) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        radius: 13,
                        backgroundColor: t.accentColor.withValues(alpha: 0.14),
                        child: Text(
                          '${entry.key + 1}',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: t.accentColor,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          entry.value,
                          style: theme.textTheme.bodyMedium?.copyWith(height: 1.45),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          const SizedBox(height: 18),
          Card(
            color: t.accentColor.withValues(alpha: 0.08),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.auto_stories_rounded, color: t.accentColor),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Local Culture Note',
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: t.accentColor,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          t.culturalNote,
                          style: theme.textTheme.bodyMedium?.copyWith(height: 1.45),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HeaderInfo extends StatelessWidget {
  final IconData icon;
  final String text;

  const _HeaderInfo({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 15, color: Colors.white.withValues(alpha: 0.9)),
        const SizedBox(width: 4),
        Text(
          text,
          style: TextStyle(color: Colors.white.withValues(alpha: 0.95), fontSize: 12),
        ),
      ],
    );
  }
}
