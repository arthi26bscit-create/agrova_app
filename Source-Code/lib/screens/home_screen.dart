import 'package:flutter/material.dart';
import '../data/agrova_data.dart';
import '../models/tradition_models.dart';
import 'categories_screen.dart';
import 'saved_screen.dart';
import 'search_screen.dart';
import 'tradition_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  final Set<String> savedIds;
  final ValueChanged<String> onToggleSave;
  final ValueChanged<int> onNavigateTab;

  const HomeScreen({
    super.key,
    required this.savedIds,
    required this.onToggleSave,
    required this.onNavigateTab,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final featured = AgrovaData.traditions.first;
    final quickHighlights = AgrovaData.traditions.skip(1).take(3).toList();

    return CustomScrollView(
      slivers: [
        SliverAppBar(
          floating: true,
          title: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(
                  'assets/images/agrova_logo.jpg',
                  width: 36,
                  height: 36,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => const CircleAvatar(
                    radius: 18,
                    backgroundColor: Color(0xFF2E6F40),
                    child: Icon(Icons.spa_rounded, size: 18, color: Colors.white),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              const Text('Agrova'),
            ],
          ),
          actions: [
            IconButton(
              tooltip: 'Farming categories',
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => CategoriesScreen(
                    savedIds: savedIds,
                    onToggleSave: onToggleSave,
                  ),
                ),
              ),
              icon: const Icon(Icons.category_outlined),
            ),
            IconButton(
              tooltip: 'Search Agrova',
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => SearchScreen(
                    savedIds: savedIds,
                    onToggleSave: onToggleSave,
                  ),
                ),
              ),
              icon: const Icon(Icons.search_rounded),
            ),
            IconButton(
              tooltip: 'Saved traditions',
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => SavedScreen(
                    savedIds: savedIds,
                    onToggleSave: onToggleSave,
                    onExploreTap: () {
                      Navigator.of(context).pop();
                      onNavigateTab(1);
                    },
                  ),
                ),
              ),
              icon: Badge(
                isLabelVisible: savedIds.isNotEmpty,
                label: Text('${savedIds.length}'),
                child: const Icon(Icons.bookmark_outline_rounded),
              ),
            ),
            const SizedBox(width: 8),
          ],
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              // Welcome Header
              Text(
                'Welcome to Agrova',
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.6,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Explore traditional farming wisdom, seasonal festivals, and living rural culture.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 18),

              // Hero Banner with Image
              _HeroBannerCard(
                imagePath: 'assets/images/hero_terraces.jpg',
                tradition: featured,
                isSaved: savedIds.contains(featured.id),
                onToggleSave: () => onToggleSave(featured.id),
                onExplore: () => _openDetail(context, featured),
              ),
              const SizedBox(height: 22),

              // Easy Navigation Section
              Text(
                'Quick Navigation',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: _NavTile(
                      icon: Icons.agriculture_rounded,
                      label: 'Traditions',
                      subtitle: '7 practices',
                      color: const Color(0xFF2E6F40),
                      onTap: () => onNavigateTab(1),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _NavTile(
                      icon: Icons.celebration_rounded,
                      label: 'Culture',
                      subtitle: '4 seasons',
                      color: const Color(0xFF6D4C41),
                      onTap: () => onNavigateTab(2),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _NavTile(
                      icon: Icons.quiz_rounded,
                      label: 'Quiz',
                      subtitle: 'Test skills',
                      color: const Color(0xFFC68B2C),
                      onTap: () => onNavigateTab(3),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Visual Stories Carousel
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Heritage & Culture',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  TextButton(
                    onPressed: () => onNavigateTab(1),
                    child: const Text('View all'),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              SizedBox(
                height: 196,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    _VisualStoryCard(
                      imagePath: 'assets/images/heirloom_seeds.jpg',
                      tag: 'Seeds',
                      title: 'Heirloom Seed Saving',
                      subtitle: 'Preserving heritage grain in earthen pots',
                      accentColor: const Color(0xFFC68B2C),
                      onTap: () => _openDetail(context, AgrovaData.traditions[2]),
                    ),
                    const SizedBox(width: 12),
                    _VisualStoryCard(
                      imagePath: 'assets/images/harvest_culture.jpg',
                      tag: 'Harvest',
                      title: 'Harvest & Winnowing',
                      subtitle: 'Community songs & thanksgiving feasts',
                      accentColor: const Color(0xFFB85D3B),
                      onTap: () => _openDetail(context, AgrovaData.traditions[5]),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Popular Practices List
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Popular Practices',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  TextButton(
                    onPressed: () => onNavigateTab(1),
                    child: const Text('See all'),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              ...quickHighlights.map(
                (item) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: _TraditionRowCard(
                    tradition: item,
                    isSaved: savedIds.contains(item.id),
                    onToggleSave: () => onToggleSave(item.id),
                    onTap: () => _openDetail(context, item),
                  ),
                ),
              ),
            ]),
          ),
        ),
      ],
    );
  }

  void _openDetail(BuildContext context, FarmingTradition tradition) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => TraditionDetailScreen(
          tradition: tradition,
          isSaved: savedIds.contains(tradition.id),
          onToggleSave: () => onToggleSave(tradition.id),
        ),
      ),
    );
  }
}

class _HeroBannerCard extends StatelessWidget {
  final String imagePath;
  final FarmingTradition tradition;
  final bool isSaved;
  final VoidCallback onToggleSave;
  final VoidCallback onExplore;

  const _HeroBannerCard({
    required this.imagePath,
    required this.tradition,
    required this.isSaved,
    required this.onToggleSave,
    required this.onExplore,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: Material(
        color: tradition.accentColor,
        child: InkWell(
          onTap: onExplore,
          child: SizedBox(
            height: 230,
            width: double.infinity,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.asset(
                  imagePath,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    color: tradition.accentColor,
                    alignment: Alignment.center,
                    child: Icon(
                      tradition.icon,
                      size: 72,
                      color: Colors.white.withValues(alpha: 0.25),
                    ),
                  ),
                ),
                // Gradient overlay for legible text
                DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.black.withValues(alpha: 0.12),
                        Colors.black.withValues(alpha: 0.72),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.22),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Text(
                              'Featured Tradition',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          const Spacer(),
                          IconButton(
                            style: IconButton.styleFrom(
                              backgroundColor: Colors.black.withValues(alpha: 0.25),
                            ),
                            onPressed: onToggleSave,
                            icon: Icon(
                              isSaved
                                  ? Icons.bookmark_rounded
                                  : Icons.bookmark_border_rounded,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                      const Spacer(),
                      Text(
                        tradition.title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.3,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${tradition.region} · ${tradition.readMinutes} min read',
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.9),
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NavTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  const _NavTile({
    required this.icon,
    required this.label,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color, size: 22),
              ),
              const SizedBox(height: 8),
              Text(
                label,
                style: theme.textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _VisualStoryCard extends StatelessWidget {
  final String imagePath;
  final String tag;
  final String title;
  final String subtitle;
  final Color accentColor;
  final VoidCallback onTap;

  const _VisualStoryCard({
    required this.imagePath,
    required this.tag,
    required this.title,
    required this.subtitle,
    required this.accentColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SizedBox(
      width: 220,
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 110,
                width: double.infinity,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.asset(
                      imagePath,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        color: accentColor.withValues(alpha: 0.18),
                        child: Icon(Icons.image_outlined, color: accentColor),
                      ),
                    ),
                    Positioned(
                      top: 8,
                      left: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: accentColor,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          tag,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      subtitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TraditionRowCard extends StatelessWidget {
  final FarmingTradition tradition;
  final bool isSaved;
  final VoidCallback onToggleSave;
  final VoidCallback onTap;

  const _TraditionRowCard({
    required this.tradition,
    required this.isSaved,
    required this.onToggleSave,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: tradition.accentColor.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(tradition.icon, color: tradition.accentColor),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      tradition.title,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${tradition.category} · ${tradition.readMinutes} min read',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: onToggleSave,
                icon: Icon(
                  isSaved
                      ? Icons.bookmark_rounded
                      : Icons.bookmark_border_rounded,
                  color: isSaved
                      ? tradition.accentColor
                      : theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
