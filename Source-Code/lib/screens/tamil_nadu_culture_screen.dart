import 'package:flutter/material.dart';
import '../theme/agrova_theme.dart';

class TamilNaduCultureScreen extends StatelessWidget {
  const TamilNaduCultureScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    const traditionalCrops = [
      _CropInfo(
        name: 'Paddy (Nel)',
        region: 'Cauvery Delta (Thanjavur)',
        note: 'Grown in wet lowlands during Kuruvai, Samba, and Thaladi seasons.',
      ),
      _CropInfo(
        name: 'Millets (Ragi, Kambu, Thinai)',
        region: 'Dryland Districts',
        note: 'Hardy, healthy grains that need very little rainwater to grow.',
      ),
      _CropInfo(
        name: 'Sugarcane & Turmeric',
        region: 'Erode, Madurai & Delta Belt',
        note: 'Harvested right before Pongal and offered in village thanksgiving.',
      ),
      _CropInfo(
        name: 'Banana & Coconut',
        region: 'River Banks & Coastal Villages',
        note: 'Every part of the plant—leaf, fruit, stem, and shell—is used daily.',
      ),
    ];

    const villagePractices = [
      _PracticeInfo(
        icon: Icons.water_drop_rounded,
        title: 'Ery (Village Tank) Irrigation',
        detail:
            'Ancient Tamil villages built connected lakes called erys to catch monsoon rain. When one tank fills, extra water flows into the next village tank.',
      ),
      _PracticeInfo(
        icon: Icons.celebration_rounded,
        title: 'Pongal & Mattu Pongal',
        detail:
            'In January, families boil freshly harvested rice in clay pots outdoors to thank the sun. The next day, farmers bathe, decorate, and honor their cattle.',
      ),
      _PracticeInfo(
        icon: Icons.music_note_rounded,
        title: 'Aadi Perukku & Folk Songs',
        detail:
            'During the monsoon month of Aadi, families celebrate rising river water and sing traditional melodies while transplanting young paddy seedlings together.',
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Tamil Nadu Farming Culture')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(22),
            child: SizedBox(
              height: 210,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    'assets/images/harvest_culture.jpg',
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
                          Colors.black.withValues(alpha: 0.1),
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
                          'Tamil Nadu\nAgricultural Heritage',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                            height: 1.2,
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          'Traditional crops, village tanks & Pongal celebrations',
                          style: TextStyle(color: Colors.white70, fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
          Text(
            'Traditional Crops',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          ...traditionalCrops.map(
            (crop) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: AgrovaTheme.softSage,
                    child: Icon(Icons.grass_rounded, color: AgrovaTheme.primaryGreen),
                  ),
                  title: Text(
                    crop.name,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  subtitle: Text('${crop.region}\n${crop.note}'),
                  isThreeLine: true,
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            'Village Farming Practices',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          ...villagePractices.map(
            (p) => Padding(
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
                        child: Icon(p.icon, color: AgrovaTheme.primaryGreen),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              p.title,
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              p.detail,
                              style: theme.textTheme.bodyMedium?.copyWith(height: 1.45),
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
          const SizedBox(height: 6),
          Card(
            clipBehavior: Clip.antiAlias,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 145,
                  width: double.infinity,
                  child: Image.asset(
                    'assets/images/heirloom_seeds.jpg',
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      color: AgrovaTheme.earthBrown.withValues(alpha: 0.16),
                      child: const Icon(Icons.grain_rounded, size: 42),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Traditional Heritage Seeds',
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Village seed banks in Tamil Nadu protect ancient rice varieties and native millets so future generations can grow climate-ready food.',
                        style: theme.textTheme.bodyMedium?.copyWith(height: 1.4),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CropInfo {
  final String name;
  final String region;
  final String note;

  const _CropInfo({
    required this.name,
    required this.region,
    required this.note,
  });
}

class _PracticeInfo {
  final IconData icon;
  final String title;
  final String detail;

  const _PracticeInfo({
    required this.icon,
    required this.title,
    required this.detail,
  });
}
