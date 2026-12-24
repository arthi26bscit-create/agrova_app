import 'package:flutter/material.dart';
import '../theme/agrova_theme.dart';

class HarvestingScreen extends StatelessWidget {
  const HarvestingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    const steps = [
      _HarvestStep(
        number: 1,
        title: 'Cutting the Ripe Crops',
        detail:
            'When grains turn golden and dry, families cut the stalks carefully by hand using curved sickles.',
      ),
      _HarvestStep(
        number: 2,
        title: 'Bundling & Threshing',
        detail:
            'Cut stalks are tied into bundles and beaten gently on a clean courtyard floor to separate the grain from the stems.',
      ),
      _HarvestStep(
        number: 3,
        title: 'Winnowing with the Wind',
        detail:
            'Farmers pour grain from bamboo trays in a light breeze. Heavy clean seeds fall straight down while light husks blow away.',
      ),
      _HarvestStep(
        number: 4,
        title: 'Sun-Drying & Safe Storage',
        detail:
            'Clean grain is dried in warm morning sunlight and stored in clay pots or mud granaries lined with dried neem leaves and wood ash.',
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Traditional Harvesting')),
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
                        Icons.wind_power_rounded,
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
                          Colors.black.withValues(alpha: 0.7),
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
                          'Collecting & Storing Crops',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'How families gather, clean, and save the harvest',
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
            'From Field to Granary',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          Text(
            'Harvesting is the happiest time on a traditional farm. Neighbors and families work together to cut ripe crops, clean the grain, and store it safely for the whole year.',
            style: theme.textTheme.bodyMedium?.copyWith(height: 1.5),
          ),
          const SizedBox(height: 18),
          ...steps.map(
            (s) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        radius: 14,
                        backgroundColor: AgrovaTheme.softSage,
                        child: Text(
                          '${s.number}',
                          style: const TextStyle(
                            color: AgrovaTheme.primaryGreen,
                            fontWeight: FontWeight.w800,
                            fontSize: 13,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              s.title,
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              s.detail,
                              style: theme.textTheme.bodyMedium?.copyWith(height: 1.4),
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
                        'Natural Grain Storage',
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Clay pots keep grain cool and dry. Dried neem leaves act as a natural shield to keep insects away without chemicals.',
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

class _HarvestStep {
  final int number;
  final String title;
  final String detail;

  const _HarvestStep({
    required this.number,
    required this.title,
    required this.detail,
  });
}
