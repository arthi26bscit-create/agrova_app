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
          const SizedBox(height: 18),
          Text(
            'Why Preserve Farming Traditions?',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          const _PurposeCard(
            icon: Icons.eco_rounded,
            title: 'Eco-Friendly Methods',
            detail:
                'Traditional farming protects soil, saves rainwater, and works in harmony with nature without heavy chemicals.',
          ),
          const SizedBox(height: 10),
          const _PurposeCard(
            icon: Icons.grain_rounded,
            title: 'Saving Native Seeds',
            detail:
                'Ancient rice varieties and hardy millets thrive in local weather and keep our food healthy and diverse.',
          ),
          const SizedBox(height: 10),
          const _PurposeCard(
            icon: Icons.groups_rounded,
            title: 'Honoring Farmers & Culture',
            detail:
                'Festivals like Pongal and village traditions remind us to respect the farmers who grow our daily food.',
          ),
          const SizedBox(height: 18),
          Card(
            color: theme.colorScheme.primaryContainer.withValues(alpha: 0.45),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'About This Project',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Agrova is a simple, student-friendly Flutter app designed to teach traditional Indian farming practices and rural culture. It includes guides, Pongal and farming festival pages, image galleries, short farming facts, searchable categories, interactive quizzes with score tracking, and a hands-on activity checklist.',
                    style: theme.textTheme.bodyMedium?.copyWith(height: 1.5),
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

class _PurposeCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String detail;

  const _PurposeCard({
    required this.icon,
    required this.title,
    required this.detail,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(9),
              decoration: BoxDecoration(
                color: AgrovaTheme.softSage,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: AgrovaTheme.primaryGreen, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    detail,
                    style: theme.textTheme.bodyMedium?.copyWith(height: 1.4),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
