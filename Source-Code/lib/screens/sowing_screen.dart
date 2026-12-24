import 'package:flutter/material.dart';
import '../theme/agrova_theme.dart';

class SowingScreen extends StatelessWidget {
  const SowingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    const steps = [
      _SowingStep(
        number: 1,
        title: 'Choose Healthy Seeds',
        detail:
            'Farmers pick large, dry, undamaged seeds from the strongest plants of the previous harvest.',
      ),
      _SowingStep(
        number: 2,
        title: 'Test & Clean the Seeds',
        detail:
            'Seeds are soaked briefly in water. Heavy, healthy seeds sink to the bottom while empty ones float and are removed.',
      ),
      _SowingStep(
        number: 3,
        title: 'Plant at the Right Depth',
        detail:
            'Seeds are placed into soft, moist soil—either scattered gently by hand or dropped through a traditional bamboo seed drill.',
      ),
      _SowingStep(
        number: 4,
        title: 'Cover Lightly & Keep Moist',
        detail:
            'A thin layer of soil protects the seeds from birds and hot sun until the first green sprouts appear.',
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Traditional Seed Sowing')),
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
                    'assets/images/heirloom_seeds.jpg',
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      color: AgrovaTheme.earthBrown,
                      alignment: Alignment.center,
                      child: const Icon(
                        Icons.grain_rounded,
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
                          Colors.black.withValues(alpha: 0.68),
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
                          'Selecting & Planting Seeds',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Simple traditional methods for strong, healthy crops',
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
            'Why Seed Selection Matters',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          Text(
            'Good crops start with good seeds. Traditional farmers save local seeds stored in clay pots with dried neem leaves and wood ash so they stay fresh and safe from insects.',
            style: theme.textTheme.bodyMedium?.copyWith(height: 1.5),
          ),
          const SizedBox(height: 20),
          Text(
            'Simple Steps for Sowing',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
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
          const SizedBox(height: 10),
          Card(
            color: AgrovaTheme.softSage,
            child: const Padding(
              padding: EdgeInsets.all(16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.lightbulb_outline_rounded, color: AgrovaTheme.primaryGreen),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Simple Tip: Spacing seeds evenly gives every baby plant enough sunlight, water, and room to grow.',
                      style: TextStyle(
                        color: AgrovaTheme.deepForestGreen,
                        fontWeight: FontWeight.w600,
                        height: 1.45,
                      ),
                    ),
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

class _SowingStep {
  final int number;
  final String title;
  final String detail;

  const _SowingStep({
    required this.number,
    required this.title,
    required this.detail,
  });
}
