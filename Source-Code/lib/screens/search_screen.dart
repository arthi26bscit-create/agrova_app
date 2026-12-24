import 'package:flutter/material.dart';
import '../data/agrova_data.dart';
import '../theme/agrova_theme.dart';
import 'farming_festivals_screen.dart';
import 'farming_gallery_screen.dart';
import 'indian_farming_screen.dart';
import 'pongal_festival_screen.dart';
import 'tamil_nadu_culture_screen.dart';
import 'tradition_detail_screen.dart';

class SearchScreen extends StatefulWidget {
  final Set<String> savedIds;
  final ValueChanged<String> onToggleSave;

  const SearchScreen({
    super.key,
    required this.savedIds,
    required this.onToggleSave,
  });

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _controller = TextEditingController();
  String _query = '';
  String _selectedType = 'All';

  static const List<String> _types = ['All', 'Traditions', 'Festivals', 'Pages'];

  static const List<String> _suggestions = [
    'Pongal',
    'Terrace',
    'Irrigation',
    'Millets',
    'Plough',
    'Harvest',
    'Tamil Nadu',
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  List<_SearchResult> _buildIndex() {
    final results = <_SearchResult>[];

    // Traditions from AgrovaData
    for (final t in AgrovaData.traditions) {
      results.add(
        _SearchResult(
          title: t.title,
          type: 'Traditions',
          subtitle: '${t.category} · ${t.region}',
          snippet: t.summary,
          keywords: '${t.title} ${t.category} ${t.region} ${t.summary}',
          icon: t.icon,
          onTap: (context) => Navigator.of(context).push(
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

    // Culture calendar events / festivals from AgrovaData
    for (final e in AgrovaData.calendarEvents) {
      results.add(
        _SearchResult(
          title: e.festival,
          type: 'Festivals',
          subtitle: '${e.seasonName} · ${e.monthRange} · ${e.region}',
          snippet: e.activity,
          keywords:
              '${e.festival} ${e.seasonName} ${e.monthRange} ${e.region} ${e.activity} ${e.culturalMeaning}',
          icon: e.icon,
          onTap: (context) => Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => const FarmingFestivalsScreen(),
            ),
          ),
        ),
      );
    }

    // Feature pages & guides
    results.addAll([
      _SearchResult(
        title: 'Pongal Festival',
        type: 'Pages',
        subtitle: 'Harvest festival · Tamil Nadu',
        snippet:
            'Four days of thanksgiving to the sun, soil, crops, and cattle (Bhogi, Thai Pongal, Mattu Pongal, Kaanum Pongal).',
        keywords:
            'pongal thai bhogi mattu kaanum festival harvest farmers cattle sugarcane sun kolam',
        icon: Icons.wb_sunny_rounded,
        onTap: (context) => Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => const PongalFestivalScreen()),
        ),
      ),
      _SearchResult(
        title: 'Farming Festivals',
        type: 'Pages',
        subtitle: 'Village culture · Across India',
        snippet:
            'Traditional farming festivals including Pongal, Aadi Perukku, Onam, Baisakhi, Makar Sankranti, Bihu, Nuakhai, and Ugadi.',
        keywords:
            'farming festivals village culture pongal aadi perukku onam baisakhi makar sankranti bihu nuakhai ugadi gudi padwa',
        icon: Icons.celebration_rounded,
        onTap: (context) => Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => const FarmingFestivalsScreen()),
        ),
      ),
      _SearchResult(
        title: 'Tamil Nadu Farming Culture',
        type: 'Pages',
        subtitle: 'Traditional crops & village practices',
        snippet:
            'Paddy, millets (ragi, kambu, thinai), sugarcane, turmeric, ery tank irrigation, and heritage seeds.',
        keywords:
            'tamil nadu culture paddy nel millets ragi kambu thinai sugarcane turmeric ery tank irrigation seeds',
        icon: Icons.temple_hindu_rounded,
        onTap: (context) => Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => const TamilNaduCultureScreen()),
        ),
      ),
      _SearchResult(
        title: 'Farming Images Gallery',
        type: 'Pages',
        subtitle: 'Photos of farmers, crops, fields & tools',
        snippet:
            'Browse traditional farming photographs filtered by Farmers, Crops, Fields, and Tools.',
        keywords:
            'images gallery photos farmers crops fields tools plough sickle muram terraces seeds',
        icon: Icons.photo_library_rounded,
        onTap: (context) => Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => const FarmingGalleryScreen()),
        ),
      ),
      _SearchResult(
        title: 'Traditional Indian Farming Guide',
        type: 'Pages',
        subtitle: 'Methods & examples for students',
        snippet:
            'Simple overview of traditional Indian agricultural practices, tools, and seasonal wisdom.',
        keywords:
            'indian farming guide methods ploughing sowing irrigation harvesting students',
        icon: Icons.menu_book_rounded,
        onTap: (context) => Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => const IndianFarmingScreen()),
        ),
      ),
    ]);

    return results;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final q = _query.trim().toLowerCase();
    final allResults = _buildIndex();

    final matches = allResults.where((item) {
      final matchesType = _selectedType == 'All' || item.type == _selectedType;
      final matchesQuery = q.isEmpty ||
          item.keywords.toLowerCase().contains(q) ||
          item.title.toLowerCase().contains(q) ||
          item.subtitle.toLowerCase().contains(q) ||
          item.snippet.toLowerCase().contains(q);
      return matchesType && matchesQuery;
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Search Agrova')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 10),
            child: TextField(
              controller: _controller,
              autofocus: true,
              textInputAction: TextInputAction.search,
              onChanged: (value) => setState(() => _query = value),
              decoration: InputDecoration(
                hintText: 'Search traditions, crops, festivals, tools...',
                prefixIcon: const Icon(Icons.search_rounded),
                suffixIcon: _query.isNotEmpty
                    ? IconButton(
                        tooltip: 'Clear search',
                        icon: const Icon(Icons.close_rounded),
                        onPressed: () {
                          _controller.clear();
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
          ),
          SizedBox(
            height: 40,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              scrollDirection: Axis.horizontal,
              itemCount: _types.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (_, index) {
                final type = _types[index];
                return ChoiceChip(
                  label: Text(type),
                  selected: type == _selectedType,
                  onSelected: (_) => setState(() => _selectedType = type),
                );
              },
            ),
          ),
          if (q.isEmpty) ...[
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: _suggestions
                      .map(
                        (tag) => ActionChip(
                          label: Text(tag),
                          onPressed: () {
                            _controller.text = tag;
                            _controller.selection = TextSelection.fromPosition(
                              TextPosition(offset: tag.length),
                            );
                            setState(() => _query = tag);
                          },
                        ),
                      )
                      .toList(),
                ),
              ),
            ),
          ],
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 6),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                q.isEmpty
                    ? 'Showing all ${matches.length} items'
                    : '${matches.length} matching result${matches.length == 1 ? '' : 's'} for "$_query"',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          Expanded(
            child: matches.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.search_off_rounded,
                            size: 52,
                            color: theme.colorScheme.onSurfaceVariant
                                .withValues(alpha: 0.6),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'No matching results found',
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Try searching for Pongal, irrigation, millets, plough, or harvest.',
                            textAlign: TextAlign.center,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                    itemCount: matches.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (_, index) {
                      final item = matches[index];
                      return Card(
                        child: ListTile(
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 8,
                          ),
                          leading: CircleAvatar(
                            backgroundColor: AgrovaTheme.softSage,
                            child: Icon(
                              item.icon,
                              color: AgrovaTheme.primaryGreen,
                            ),
                          ),
                          title: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  item.title,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: theme.colorScheme.secondaryContainer,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  item.type,
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w700,
                                    color: theme.colorScheme.onSecondaryContainer,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          subtitle: Padding(
                            padding: const EdgeInsets.only(top: 4),
                            child: Text(
                              '${item.subtitle}\n${item.snippet}',
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          isThreeLine: true,
                          trailing: const Icon(Icons.chevron_right_rounded),
                          onTap: () => item.onTap(context),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _SearchResult {
  final String title;
  final String type;
  final String subtitle;
  final String snippet;
  final String keywords;
  final IconData icon;
  final void Function(BuildContext context) onTap;

  const _SearchResult({
    required this.title,
    required this.type,
    required this.subtitle,
    required this.snippet,
    required this.keywords,
    required this.icon,
    required this.onTap,
  });
}
