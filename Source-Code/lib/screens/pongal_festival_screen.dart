import 'package:flutter/material.dart';
import '../theme/agrova_theme.dart';

class PongalFestivalScreen extends StatelessWidget {
  const PongalFestivalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    const fourDays = [
      _PongalDayInfo(
        day: 'Day 1',
        title: 'Bhogi Pongal',
        icon: Icons.cleaning_services_rounded,
        description:
            'Homes and granaries are cleaned and decorated with fresh rice-flour kolams. Old items are discarded to welcome the new harvest season with renewal and gratitude.',
      ),
      _PongalDayInfo(
        day: 'Day 2',
        title: 'Thai Pongal (Surya Pongal)',
        icon: Icons.wb_sunny_rounded,
        description:
            'The main harvest day. Families boil newly harvested rice, milk, and jaggery in a decorated clay pot outdoors until it overflows, shouting "Pongalo Pongal!" to thank the Sun God.',
      ),
      _PongalDayInfo(
        day: 'Day 3',
        title: 'Mattu Pongal',
        icon: Icons.pets_rounded,
        description:
            'A day dedicated to cattle—cows, oxen, and buffaloes that plough the land and support every farmer. Animals are bathed, adorned with garlands, painted horns, and bells, and fed sweet pongal.',
      ),
      _PongalDayInfo(
        day: 'Day 4',
        title: 'Kaanum Pongal',
        icon: Icons.groups_rounded,
        description:
            'Families visit relatives, elders, and friends, gather along riverbanks and village commons, and share traditional meals while strengthening community bonds after the harvest.',
      ),
    ];

    const farmingConnections = [
      _FarmingLink(
        icon: Icons.wb_sunny_outlined,
        title: 'Gratitude to the Sun & Nature',
        detail:
            'Pongal marks the start of the Tamil month of Thai, when the sun begins its northward journey (Uttarayana). Farmers thank the sun, rain, fertile soil, and wind for a bountiful harvest.',
      ),
      _FarmingLink(
        icon: Icons.grass_rounded,
        title: 'Celebrating the First Harvest',
        detail:
            'Paddy, sugarcane, turmeric, and ginger are freshly harvested just before Pongal. Cooking the very first grains from the field turns the festival into a living celebration of agricultural labor.',
      ),
      _FarmingLink(
        icon: Icons.agriculture_rounded,
        title: 'Honoring Cattle & Farm Companions',
        detail:
            'Traditional farming relies deeply on oxen and cows for ploughing, transport, irrigation, and natural manure. Mattu Pongal celebrates these animals as equal partners in feeding the village.',
      ),
      _FarmingLink(
        icon: Icons.eco_rounded,
        title: 'Sustainable Rural Traditions',
        detail:
            'Clay pots, banana leaves, mango-leaf torans, sugarcane stalks, and rice-flour kolams are all biodegradable and locally sourced—reflecting a zero-waste farming lifestyle.',
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Pongal Festival')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(22),
            child: SizedBox(
              height: 220,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    'assets/images/pongal_pot.jpg',
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      color: AgrovaTheme.earthBrown,
                      alignment: Alignment.center,
                      child: const Icon(
                        Icons.celebration_rounded,
                        size: 64,
                        color: Colors.white54,
                      ),
                    ),
                  ),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black.withValues(alpha: 0.08),
                          Colors.black.withValues(alpha: 0.72),
                        ],
                      ),
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          'Pongal\nHarvest Festival of Tamil Nadu',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                            height: 1.2,
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          'Four days of thanksgiving to the sun, soil, crops & cattle',
                          style: TextStyle(color: Colors.white70, fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'About Pongal',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Pongal is the most beloved four-day harvest festival celebrated across Tamil Nadu every January. The word "Pongal" means "to boil over," symbolizing abundance, prosperity, and joy in every farming household.',
                    style: theme.textTheme.bodyMedium?.copyWith(height: 1.5),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
          Text(
            'Connection with Farmers & Agriculture',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          ...farmingConnections.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: AgrovaTheme.softSage,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(item.icon, color: AgrovaTheme.primaryGreen),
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
                            const SizedBox(height: 4),
                            Text(
                              item.detail,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                height: 1.45,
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
          ),
          const SizedBox(height: 12),
          Text(
            'The Four Days of Pongal',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          ...fourDays.map(
            (d) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        backgroundColor: theme.colorScheme.secondaryContainer,
                        child: Icon(d.icon, color: AgrovaTheme.earthBrown),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${d.day} · ${d.title}',
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              d.description,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                height: 1.45,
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
          ),
          const SizedBox(height: 14),
          Text(
            'Traditional Pongal Moments',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          _GalleryCard(
            imagePath: 'assets/images/mattu_pongal.jpg',
            title: 'Mattu Pongal – Honoring Farm Cattle',
            caption:
                'Farmers bathe and decorate their bulls and cows with painted horns, marigold garlands, and bells in gratitude for their year-round work in the fields.',
          ),
          const SizedBox(height: 12),
          _GalleryCard(
            imagePath: 'assets/images/harvest_culture.jpg',
            title: 'Harvest Thanksgiving in the Village',
            caption:
                'Freshly cut paddy, sugarcane, and turmeric bring families and neighbors together to celebrate the fruits of months of sowing and irrigation.',
          ),
        ],
      ),
    );
  }
}

class _GalleryCard extends StatelessWidget {
  final String imagePath;
  final String title;
  final String caption;

  const _GalleryCard({
    required this.imagePath,
    required this.title,
    required this.caption,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 175,
            width: double.infinity,
            child: Image.asset(
              imagePath,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                color: AgrovaTheme.earthBrown.withValues(alpha: 0.16),
                alignment: Alignment.center,
                child: const Icon(Icons.image_outlined, size: 42),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  caption,
                  style: theme.textTheme.bodyMedium?.copyWith(height: 1.4),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PongalDayInfo {
  final String day;
  final String title;
  final IconData icon;
  final String description;

  const _PongalDayInfo({
    required this.day,
    required this.title,
    required this.icon,
    required this.description,
  });
}

class _FarmingLink {
  final IconData icon;
  final String title;
  final String detail;

  const _FarmingLink({
    required this.icon,
    required this.title,
    required this.detail,
  });
}
