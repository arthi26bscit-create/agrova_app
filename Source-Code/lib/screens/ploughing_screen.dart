import 'package:flutter/material.dart';
import '../theme/agrova_theme.dart';

class PloughingScreen extends StatelessWidget {
  const PloughingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    const steps = [
      _PloughStep(
        number: 1,
        title: 'Clear the Field',
        detail:
            'Farmers remove dry weeds, old crop stalks, and big stones so the soil is clean and ready.',
      ),
      _PloughStep(
        number: 2,
        title: 'Loosen the Soil',
        detail:
            'A wooden plough (hal) pulled by oxen turns and loosens the hard top layer of earth.',
      ),
      _PloughStep(
        number: 3,
        title: 'Break Big Clods & Level',
        detail:
            'A flat wooden plank (pata) is dragged across the field to break big soil lumps and make the ground flat.',
      ),
      _PloughStep(
        number: 4,
        title: 'Add Natural Manure',
        detail:
            'Aged cow dung and compost are mixed into the soft soil so future seeds get plenty of nutrients.',
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Traditional Ploughing')),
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
                    'assets/images/traditional_ploughing.jpg',
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      color: AgrovaTheme.earthBrown,
                      alignment: Alignment.center,
                      child: const Icon(
                        Icons.landscape_rounded,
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
                          'Preparing the Land',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 23,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'How farmers get soil ready for healthy crops',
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
            'Why Do Farmers Plough?',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          Text(
            'Ploughing is the first step of cultivation. Turning the soil lets fresh air and rainwater soak deep into the ground, brings hidden nutrients to the top, and makes it easy for young plant roots to grow strong.',
            style: theme.textTheme.bodyMedium?.copyWith(height: 1.5),
          ),
          const SizedBox(height: 20),
          Text(
            'How Land Is Prepared',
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
                      'Did you know? Ploughing with oxen is gentle on the earth—it does not crush tiny helpful worms and microbes living in the soil.',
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

class _PloughStep {
  final int number;
  final String title;
  final String detail;

  const _PloughStep({
    required this.number,
    required this.title,
    required this.detail,
  });
}
