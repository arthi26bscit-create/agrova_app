import 'package:flutter/material.dart';
import '../theme/agrova_theme.dart';

class FarmingFestivalsScreen extends StatelessWidget {
  const FarmingFestivalsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    const villageImportance = [
      _ImportanceInfo(
        icon: Icons.groups_rounded,
        title: 'Strengthening Community Unity',
        detail:
            'Farming festivals bring entire villages together across families and neighborhoods to celebrate hard work, share freshly cooked meals, and support one another for the next season.',
      ),
      _ImportanceInfo(
        icon: Icons.wb_sunny_rounded,
        title: 'Gratitude to Nature & Livestock',
        detail:
            'These celebrations remind everyone that food comes from the sun, monsoon rain, fertile soil, rivers, and farm cattle—encouraging deep respect for the environment.',
      ),
      _ImportanceInfo(
        icon: Icons.calendar_month_rounded,
        title: 'Marking the Agricultural Rhythm',
        detail:
            'Festivals act as a living calendar, signaling key moments of the year such as ploughing, monsoon sowing, river swelling, and harvesting.',
      ),
      _ImportanceInfo(
        icon: Icons.auto_stories_rounded,
        title: 'Passing Down Traditions',
        detail:
            'Folk songs, kolams, traditional recipes, and village games taught during festivals keep ancient agricultural wisdom alive for younger generations.',
      ),
    ];

    const festivals = [
      _FestivalInfo(
        name: 'Pongal',
        region: 'Tamil Nadu',
        season: 'January (Winter Harvest)',
        icon: Icons.rice_bowl_rounded,
        description:
            'A four-day harvest festival thanking the sun, rain, and farm cattle. Families boil freshly harvested rice and jaggery outdoors until it overflows, symbolizing abundance.',
      ),
      _FestivalInfo(
        name: 'Aadi Perukku',
        region: 'Tamil Nadu (Cauvery Basin)',
        season: 'July – August (Monsoon)',
        icon: Icons.water_rounded,
        description:
            'Celebrated when monsoon rains swell the rivers. Villagers gather on riverbanks to thank the water goddess and begin sowing paddy for the new season.',
      ),
      _FestivalInfo(
        name: 'Onam',
        region: 'Kerala',
        season: 'August – September',
        icon: Icons.local_florist_rounded,
        description:
            'Kerala’s grand harvest festival marked by floral carpets (Pookalam), boat races, and the traditional Onam Sadhya feast made from freshly harvested local produce.',
      ),
      _FestivalInfo(
        name: 'Baisakhi',
        region: 'Punjab & North India',
        season: 'April (Spring Harvest)',
        icon: Icons.agriculture_rounded,
        description:
            'Celebrates the golden wheat harvest with energetic Bhangra and Gidda dances, village fairs, and thanksgiving prayers for a prosperous year ahead.',
      ),
      _FestivalInfo(
        name: 'Makar Sankranti',
        region: 'Across India',
        season: 'January (Winter Harvest)',
        icon: Icons.wb_twilight_rounded,
        description:
            'Marks the sun’s northward journey and the end of winter harvest. People celebrate with kite flying, sesame-jaggery sweets, and sharing new grains.',
      ),
      _FestivalInfo(
        name: 'Bihu (Magh & Bohag)',
        region: 'Assam',
        season: 'January & April',
        icon: Icons.music_note_rounded,
        description:
            'Assam’s seasonal farming festivals celebrating the beginning of sowing and the completion of harvest with community feasts, folk dances, and Bihu songs.',
      ),
      _FestivalInfo(
        name: 'Nuakhai',
        region: 'Odisha & Chhattisgarh',
        season: 'August – September',
        icon: Icons.grain_rounded,
        description:
            'Literally meaning "new rice," Nuakhai celebrates the first harvest of paddy. Families offer the new grain to deities and elders before eating together.',
      ),
      _FestivalInfo(
        name: 'Ugadi / Gudi Padwa',
        region: 'Andhra, Telangana, Karnataka & Maharashtra',
        season: 'March – April (Spring)',
        icon: Icons.eco_rounded,
        description:
            'Welcomes the traditional agricultural New Year with fresh mango leaves, neem-jaggery dishes symbolizing life’s flavors, and prayers for timely monsoon rains.',
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Farming Festivals')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(22),
            child: SizedBox(
              height: 205,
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
                          'Traditional\nFarming Festivals',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                            height: 1.2,
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          'Celebrating harvests, seasons & village unity across India',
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
            'Importance in Village Culture',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          ...villageImportance.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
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
          const SizedBox(height: 14),
          Text(
            'Traditional Festivals & Descriptions',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          ...festivals.map(
            (f) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            backgroundColor: theme.colorScheme.secondaryContainer,
                            child: Icon(f.icon, color: AgrovaTheme.earthBrown),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  f.name,
                                  style: theme.textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                Text(
                                  '${f.region} · ${f.season}',
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: theme.colorScheme.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        f.description,
                        style: theme.textTheme.bodyMedium?.copyWith(height: 1.45),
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

class _ImportanceInfo {
  final IconData icon;
  final String title;
  final String detail;

  const _ImportanceInfo({
    required this.icon,
    required this.title,
    required this.detail,
  });
}

class _FestivalInfo {
  final String name;
  final String region;
  final String season;
  final IconData icon;
  final String description;

  const _FestivalInfo({
    required this.name,
    required this.region,
    required this.season,
    required this.icon,
    required this.description,
  });
}
