import 'package:flutter/material.dart';
import '../theme/agrova_theme.dart';

class AboutScreen extends StatelessWidget {
  final int savedCount;
  final VoidCallback onExploreTraditions;

  const AboutScreen({
    super.key,
    required this.savedCount,
    required this.onExploreTraditions,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('About Agrova')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(22),
              child: Column(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(18),
                    child: Image.asset(
                      'assets/images/agrova_logo.jpg',
                      width: 76,
                      height: 76,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => const CircleAvatar(
                        radius: 38,
                        backgroundColor: AgrovaTheme.primaryGreen,
                        child: Icon(Icons.spa_rounded, size: 36, color: Colors.white),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    'Agrova – Farming Traditions',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Version 1.0.0',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    'Agrova celebrates traditional farming methods, heirloom seeds, seasonal rhythms, and local rural culture. Learn offline at your own pace and keep timeless agricultural wisdom alive.',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium?.copyWith(height: 1.5),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.eco_rounded, color: AgrovaTheme.primaryGreen),
                  title: const Text(
                    'Traditional Practices',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  subtitle: const Text('7 step-by-step guides across 5 categories'),
                  onTap: onExploreTraditions,
                  trailing: const Icon(Icons.chevron_right_rounded),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.bookmark_rounded, color: AgrovaTheme.earthBrown),
                  title: const Text(
                    'Saved Bookmarks',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  subtitle: Text('$savedCount tradition${savedCount == 1 ? '' : 's'} saved offline'),
                ),
                const Divider(height: 1),
                const ListTile(
                  leading: Icon(Icons.offline_pin_rounded, color: AgrovaTheme.primaryGreen),
                  title: Text(
                    'Offline First',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  subtitle: Text('All guides, festivals, and quizzes work without internet'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
