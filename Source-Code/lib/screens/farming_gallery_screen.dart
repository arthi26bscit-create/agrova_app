import 'package:flutter/material.dart';
import '../theme/agrova_theme.dart';

class FarmingGalleryScreen extends StatefulWidget {
  const FarmingGalleryScreen({super.key});

  @override
  State<FarmingGalleryScreen> createState() => _FarmingGalleryScreenState();
}

class _FarmingGalleryScreenState extends State<FarmingGalleryScreen> {
  String _selectedCategory = 'All';

  static const List<String> _categories = [
    'All',
    'Farmers',
    'Crops',
    'Fields',
    'Tools',
  ];

  static const List<_GalleryItem> _items = [
    _GalleryItem(
      title: 'Farmers in the Paddy Field',
      category: 'Farmers',
      subtitle: 'Transplanting young rice seedlings in morning light',
      description:
          'Rural farmers work together in flooded paddy beds, carefully planting seedlings by hand so every row receives even water and sunlight.',
      imagePath: 'assets/images/traditional_farmers.jpg',
      icon: Icons.groups_rounded,
    ),
    _GalleryItem(
      title: 'Traditional Harvest Crops',
      category: 'Crops',
      subtitle: 'Golden paddy, sugarcane, turmeric & native millets',
      description:
          'Freshly harvested grains and cash crops gathered on woven mats reflect months of seasonal care, natural rainfall, and fertile soil.',
      imagePath: 'assets/images/traditional_crops.jpg',
      icon: Icons.grass_rounded,
    ),
    _GalleryItem(
      title: 'Green Agricultural Fields',
      category: 'Fields',
      subtitle: 'Sunlit terraced plots lined with coconut palms',
      description:
          'Traditional field layouts with earthen bunds retain monsoon rainwater naturally and create a thriving habitat for crops and birds.',
      imagePath: 'assets/images/traditional_fields.jpg',
      icon: Icons.landscape_rounded,
    ),
    _GalleryItem(
      title: 'Traditional Farming Tools',
      category: 'Tools',
      subtitle: 'Wooden plough, sickles, bamboo winnow & clay pot',
      description:
          'Hand-crafted tools like the wooden kalappai plough, curved iron sickles, and bamboo muram winnowing basket have served farmers for generations.',
      imagePath: 'assets/images/farming_tools.jpg',
      icon: Icons.handyman_rounded,
    ),
    _GalleryItem(
      title: 'Mountain Terrace Farming',
      category: 'Fields',
      subtitle: 'Layered hillsides shaped to conserve soil and water',
      description:
          'Terraced fields slow down rainwater runoff on slopes, keeping topsoil rich and enabling steady harvests across hilly regions.',
      imagePath: 'assets/images/hero_terraces.jpg',
      icon: Icons.terrain_rounded,
    ),
    _GalleryItem(
      title: 'Heritage Seeds Collection',
      category: 'Crops',
      subtitle: 'Ancient rice varieties and drought-hardy millets',
      description:
          'Community seed banks safeguard traditional native seeds so future generations can grow resilient, nutritious crops without heavy chemicals.',
      imagePath: 'assets/images/heirloom_seeds.jpg',
      icon: Icons.grain_rounded,
    ),
  ];

  void _openPreview(_GalleryItem item) {
    showDialog<void>(
      context: context,
      builder: (ctx) => Dialog(
        insetPadding: const EdgeInsets.all(16),
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                AspectRatio(
                  aspectRatio: 16 / 11,
                  child: Image.asset(
                    item.imagePath,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      color: AgrovaTheme.softSage,
                      alignment: Alignment.center,
                      child: Icon(
                        item.icon,
                        size: 54,
                        color: AgrovaTheme.primaryGreen,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: IconButton.filled(
                    style: IconButton.styleFrom(
                      backgroundColor: Colors.black54,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () => Navigator.of(ctx).pop(),
                    icon: const Icon(Icons.close_rounded),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AgrovaTheme.softSage,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      item.category,
                      style: const TextStyle(
                        color: AgrovaTheme.deepForestGreen,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    item.title,
                    style: Theme.of(ctx).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    item.description,
                    style: Theme.of(ctx).textTheme.bodyMedium?.copyWith(
                          height: 1.45,
                        ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final filtered = _selectedCategory == 'All'
        ? _items
        : _items.where((i) => i.category == _selectedCategory).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Farming Images')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
        children: [
          Text(
            'Explore traditional farming through farmers, crops, fields, and hand-crafted tools. Tap any photo to view it up close.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
              height: 1.45,
            ),
          ),
          const SizedBox(height: 14),
          SizedBox(
            height: 40,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _categories.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (_, index) {
                final cat = _categories[index];
                final isSelected = cat == _selectedCategory;
                return ChoiceChip(
                  label: Text(cat),
                  selected: isSelected,
                  onSelected: (_) => setState(() => _selectedCategory = cat),
                );
              },
            ),
          ),
          const SizedBox(height: 16),
          ...filtered.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: Card(
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: () => _openPreview(item),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: 200,
                        width: double.infinity,
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            Image.asset(
                              item.imagePath,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => Container(
                                color: AgrovaTheme.earthBrown
                                    .withValues(alpha: 0.14),
                                alignment: Alignment.center,
                                child: Icon(
                                  item.icon,
                                  size: 48,
                                  color: AgrovaTheme.earthBrown,
                                ),
                              ),
                            ),
                            Positioned(
                              top: 12,
                              left: 12,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.black.withValues(alpha: 0.6),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Text(
                                  item.category,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(14),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: AgrovaTheme.softSage,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Icon(
                                item.icon,
                                size: 20,
                                color: AgrovaTheme.primaryGreen,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item.title,
                                    style: theme.textTheme.titleSmall?.copyWith(
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  const SizedBox(height: 3),
                                  Text(
                                    item.subtitle,
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color: theme.colorScheme.onSurfaceVariant,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const Icon(Icons.zoom_in_rounded, size: 20),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _GalleryItem {
  final String title;
  final String category;
  final String subtitle;
  final String description;
  final String imagePath;
  final IconData icon;

  const _GalleryItem({
    required this.title,
    required this.category,
    required this.subtitle,
    required this.description,
    required this.imagePath,
    required this.icon,
  });
}
