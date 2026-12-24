import 'package:flutter/material.dart';
import '../data/agrova_data.dart';
import '../theme/agrova_theme.dart';
import 'farming_festivals_screen.dart';
import 'farming_gallery_screen.dart';
import 'harvesting_screen.dart';
import 'indian_farming_screen.dart';
import 'irrigation_screen.dart';
import 'ploughing_screen.dart';
import 'pongal_festival_screen.dart';
import 'sowing_screen.dart';
import 'tamil_nadu_culture_screen.dart';
import 'tradition_detail_screen.dart';

class CategoriesScreen extends StatefulWidget {
  final Set<String> savedIds;
  final ValueChanged<String> onToggleSave;

  const CategoriesScreen({
    super.key,
    required this.savedIds,
    required this.onToggleSave,
  });

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';
  String? _selectedCategory;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<_CategoryGroup> get _categories => const [
        _CategoryGroup(
          id: 'ploughing',
          name: 'Ploughing & Soil',
          subtitle: 'Preparing fertile land naturally',
          icon: Icons.agriculture_rounded,
          color: AgrovaTheme.earthBrown,
        ),
        _CategoryGroup(
          id: 'sowing',
          name: 'Sowing & Seeds',
          subtitle: 'Heirloom seeds & planting rhythm',
          icon: Icons.grain_rounded,
          color: AgrovaTheme.primaryGreen,
        ),
        _CategoryGroup(
          id: 'irrigation',
          name: 'Irrigation & Water',
          subtitle: 'Tanks, canals & rain harvesting',
          icon: Icons.water_drop_rounded,
          color: Color(0xFF2B6CB0),
        ),
        _CategoryGroup(
          id: 'harvesting',
          name: 'Harvesting & Tools',
          subtitle: 'Reaping crops & traditional tools',
          icon: Icons.handyman_rounded,
          color: Color(0xFF975A16),
        ),
        _CategoryGroup(
          id: 'festivals',
          name: 'Festivals & Culture',
          subtitle: 'Pongal, Aadi Perukku & village life',
          icon: Icons.celebration_rounded,
          color: Color(0xFFB83227),
        ),
        _CategoryGroup(
          id: 'gallery',
          name: 'Guides & Images',
          subtitle: 'Visual gallery & student guides',
          icon: Icons.photo_library_rounded,
          color: Color(0xFF558B2F),
        ),
      ];

  List<_CategoryItem> _buildAllItems() {
    final items = <_CategoryItem>[];

    // Map existing traditions into categories
    for (final t in AgrovaData.traditions) {
      final catLower = t.category.toLowerCase();
      String catId = 'sowing';
      if (catLower.contains('soil') || catLower.contains('plough')) {
        catId = 'ploughing';
      } else if (catLower.contains('water') || catLower.contains('irrig')) {
        catId = 'irrigation';
      } else if (catLower.contains('harvest') || catLower.contains('tool')) {
        catId = 'harvesting';
      } else if (catLower.contains('culture') || catLower.contains('festival')) {
        catId = 'festivals';
      }

      items.add(
        _CategoryItem(
          categoryId: catId,
          categoryName: _categories.firstWhere((c) => c.id == catId).name,
          title: t.title,
          subtitle: '${t.category} · ${t.region}',
          description: t.summary,
          icon: t.icon,
          onTap: (ctx) => Navigator.of(ctx).push(
            MaterialPageRoute(
              builder: (_) => TraditionDetailScreen(
                tradition: t,
                isSaved: widget.savedIds.contains(t.id),
                onToggleSave: () => widget.onToggleSave(t.id),
              ),
            ),
          ),
        ),
      );
    }

    // Add dedicated topic screens
    items.addAll([
      _CategoryItem(
        categoryId: 'ploughing',
        categoryName: 'Ploughing & Soil',
        title: 'Traditional Ploughing',
        subtitle: 'Soil preparation · Wooden kalappai plough',
        description:
            'How oxen-drawn wooden ploughs loosen topsoil gently and preserve earthworms and moisture.',
        icon: Icons.agriculture_rounded,
        onTap: (ctx) => Navigator.of(ctx).push(
          MaterialPageRoute(builder: (_) => const PloughingScreen()),
        ),
      ),
      _CategoryItem(
        categoryId: 'sowing',
        categoryName: 'Sowing & Seeds',
        title: 'Traditional Sowing',
        subtitle: 'Monsoon planting · Heritage seeds',
        description:
            'Seasonal seed selection, broadcasting, and line-sowing methods passed down across generations.',
        icon: Icons.spa_rounded,
        onTap: (ctx) => Navigator.of(ctx).push(
          MaterialPageRoute(builder: (_) => const SowingScreen()),
        ),
      ),
      _CategoryItem(
        categoryId: 'irrigation',
        categoryName: 'Irrigation & Water',
        title: 'Traditional Irrigation',
        subtitle: 'Ery tanks, wells & channels',
        description:
            'Village rainwater harvesting tanks and gravity-fed channels that keep fields watered sustainably.',
        icon: Icons.water_drop_rounded,
        onTap: (ctx) => Navigator.of(ctx).push(
          MaterialPageRoute(builder: (_) => const IrrigationScreen()),
        ),
      ),
      _CategoryItem(
        categoryId: 'harvesting',
        categoryName: 'Harvesting & Tools',
        title: 'Traditional Harvesting',
        subtitle: 'Sickles, threshing & winnowing',
        description:
            'Community reaping, sun-drying, and separating grains cleanly using bamboo winnowing baskets.',
        icon: Icons.grass_rounded,
        onTap: (ctx) => Navigator.of(ctx).push(
          MaterialPageRoute(builder: (_) => const HarvestingScreen()),
        ),
      ),
      _CategoryItem(
        categoryId: 'festivals',
        categoryName: 'Festivals & Culture',
        title: 'Pongal Festival',
        subtitle: 'Tamil Nadu harvest celebration',
        description:
            'Four days of thanksgiving to the sun, rain, soil, crops, and farm cattle.',
        icon: Icons.wb_sunny_rounded,
        onTap: (ctx) => Navigator.of(ctx).push(
          MaterialPageRoute(builder: (_) => const PongalFestivalScreen()),
        ),
      ),
      _CategoryItem(
        categoryId: 'festivals',
        categoryName: 'Festivals & Culture',
        title: 'Farming Festivals of India',
        subtitle: 'Pongal, Onam, Baisakhi, Bihu & more',
        description:
            'Explore traditional harvest festivals and their importance in village culture.',
        icon: Icons.celebration_rounded,
        onTap: (ctx) => Navigator.of(ctx).push(
          MaterialPageRoute(builder: (_) => const FarmingFestivalsScreen()),
        ),
      ),
      _CategoryItem(
        categoryId: 'festivals',
        categoryName: 'Festivals & Culture',
        title: 'Tamil Nadu Farming Culture',
        subtitle: 'Traditional crops & village practices',
        description:
            'Paddy, millets, sugarcane, turmeric, ery tank irrigation, and community seed banks.',
        icon: Icons.temple_hindu_rounded,
        onTap: (ctx) => Navigator.of(ctx).push(
          MaterialPageRoute(builder: (_) => const TamilNaduCultureScreen()),
        ),
      ),
      _CategoryItem(
        categoryId: 'gallery',
        categoryName: 'Guides & Images',
        title: 'Farming Images Gallery',
        subtitle: 'Farmers, crops, fields & tools',
        description:
            'Filterable photo gallery showcasing traditional farming scenes with tap-to-preview.',
        icon: Icons.photo_library_rounded,
        onTap: (ctx) => Navigator.of(ctx).push(
          MaterialPageRoute(builder: (_) => const FarmingGalleryScreen()),
        ),
      ),
      _CategoryItem(
        categoryId: 'gallery',
        categoryName: 'Guides & Images',
        title: 'Traditional Indian Farming Guide',
        subtitle: 'Simple methods & examples',
        description:
            'A student-friendly overview of India’s timeless agricultural practices.',
        icon: Icons.menu_book_rounded,
        onTap: (ctx) => Navigator.of(ctx).push(
          MaterialPageRoute(builder: (_) => const IndianFarmingScreen()),
        ),
      ),
    ]);

    return items;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final allItems = _buildAllItems();
    final q = _query.trim().toLowerCase();

    final filteredItems = allItems.where((item) {
      final matchesCat =
          _selectedCategory == null || item.categoryId == _selectedCategory;
      final matchesQuery = q.isEmpty ||
          item.title.toLowerCase().contains(q) ||
          item.subtitle.toLowerCase().contains(q) ||
          item.description.toLowerCase().contains(q) ||
          item.categoryName.toLowerCase().contains(q);
      return matchesCat && matchesQuery;
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Farming Categories')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
        children: [
          TextField(
            controller: _searchController,
            onChanged: (value) => setState(() => _query = value),
            decoration: InputDecoration(
              hintText: 'Search categories, traditions, or topics...',
              prefixIcon: const Icon(Icons.search_rounded),
              suffixIcon: _query.isNotEmpty
                  ? IconButton(
                      tooltip: 'Clear',
                      icon: const Icon(Icons.close_rounded),
                      onPressed: () {
                        _searchController.clear();
                        setState(() => _query = '');
                      },
                    )
                  : null,
              filled: true,
              fillColor: theme.colorScheme.surfaceContainerHighest
                  .withValues(alpha: 0.65),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide.none,
              ),
              contentPadding: const EdgeInsets.symmetric(vertical: 0),
            ),
          ),
          const SizedBox(height: 16),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _categories.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 1.32,
            ),
            itemBuilder: (_, index) {
              final cat = _categories[index];
              final isSelected = _selectedCategory == cat.id;
              final count =
                  allItems.where((i) => i.categoryId == cat.id).length;

              return Card(
                color: isSelected
                    ? cat.color.withValues(alpha: 0.14)
                    : theme.cardColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: BorderSide(
                    color: isSelected
                        ? cat.color
                        : theme.colorScheme.outlineVariant,
                    width: isSelected ? 1.8 : 1,
                  ),
                ),
                child: InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: () => setState(() {
                    _selectedCategory = isSelected ? null : cat.id;
                  }),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: cat.color.withValues(alpha: 0.14),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Icon(cat.icon, color: cat.color, size: 20),
                            ),
                            Text(
                              '$count items',
                              style: theme.textTheme.bodySmall?.copyWith(
                                fontWeight: FontWeight.w700,
                                color: cat.color,
                              ),
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              cat.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            Text(
                              cat.subtitle,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant,
                                fontSize: 11,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: Text(
                  _selectedCategory == null
                      ? 'Matching Results (${filteredItems.length})'
                      : '${_categories.firstWhere((c) => c.id == _selectedCategory).name} (${filteredItems.length})',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              if (_selectedCategory != null)
                TextButton(
                  onPressed: () => setState(() => _selectedCategory = null),
                  child: const Text('Show All'),
                ),
            ],
          ),
          const SizedBox(height: 8),
          if (filteredItems.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 32),
              child: Center(
                child: Column(
                  children: [
                    Icon(
                      Icons.search_off_rounded,
                      size: 46,
                      color: theme.colorScheme.onSurfaceVariant
                          .withValues(alpha: 0.6),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'No matching traditions or topics found.',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            )
          else
            ...filteredItems.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Card(
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 8,
                    ),
                    leading: CircleAvatar(
                      backgroundColor: AgrovaTheme.softSage,
                      child: Icon(item.icon, color: AgrovaTheme.primaryGreen),
                    ),
                    title: Text(
                      item.title,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 3),
                      child: Text(
                        '${item.categoryName} · ${item.subtitle}\n${item.description}',
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    isThreeLine: true,
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () => item.onTap(context),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _CategoryGroup {
  final String id;
  final String name;
  final String subtitle;
  final IconData icon;
  final Color color;

  const _CategoryGroup({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.icon,
    required this.color,
  });
}

class _CategoryItem {
  final String categoryId;
  final String categoryName;
  final String title;
  final String subtitle;
  final String description;
  final IconData icon;
  final void Function(BuildContext context) onTap;

  const _CategoryItem({
    required this.categoryId,
    required this.categoryName,
    required this.title,
    required this.subtitle,
    required this.description,
    required this.icon,
    required this.onTap,
  });
}
