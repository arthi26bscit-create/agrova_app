import 'package:flutter/material.dart';
import '../data/agrova_data.dart';
import 'tradition_detail_screen.dart';

class SavedScreen extends StatelessWidget {
  final Set<String> savedIds;
  final ValueChanged<String> onToggleSave;
  final VoidCallback onExploreTap;

  const SavedScreen({
    super.key,
    required this.savedIds,
    required this.onToggleSave,
    required this.onExploreTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final savedItems = AgrovaData.traditions
        .where((item) => savedIds.contains(item.id))
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Saved Traditions')),
      body: savedItems.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(28),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.bookmark_border_rounded,
                      size: 56,
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'No saved traditions yet',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Bookmark practices you want to revisit offline anytime.',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 18),
                    FilledButton.tonal(
                      onPressed: onExploreTap,
                      child: const Text('Explore Traditions'),
                    ),
                  ],
                ),
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
              itemCount: savedItems.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final item = savedItems[index];
                return Card(
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 8,
                    ),
                    leading: Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: item.accentColor.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(item.icon, color: item.accentColor),
                    ),
                    title: Text(
                      item.title,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    subtitle: Text('${item.region} · ${item.category}'),
                    trailing: IconButton(
                      onPressed: () => onToggleSave(item.id),
                      icon: Icon(Icons.bookmark_rounded, color: item.accentColor),
                    ),
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => TraditionDetailScreen(
                          tradition: item,
                          isSaved: true,
                          onToggleSave: () => onToggleSave(item.id),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
