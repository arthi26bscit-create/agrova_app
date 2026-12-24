import 'package:flutter/material.dart';
import '../theme/agrova_theme.dart';
import 'harvesting_screen.dart';
import 'irrigation_screen.dart';
import 'ploughing_screen.dart';
import 'sowing_screen.dart';

class IndianFarmingScreen extends StatelessWidget {
  const IndianFarmingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final methods = const [
      _StudentMethod(
        title: '1. Preparing the Soil with Bullocks & Wooden Plow',
        simpleExplanation:
            'Before planting seeds, farmers loosen the soil using a wooden plow (hal) pulled by oxen. Loose soil lets air, water, and plant roots move easily.',
        studentExample:
            'Example: Think of digging soft soil in a garden pot before planting a flower seed—it helps the baby plant breathe and grow faster.',
        icon: Icons.agriculture_rounded,
      ),
      _StudentMethod(
        title: '2. Growing Crops in Two Main Seasons',
        simpleExplanation:
            'Indian farmers follow the weather carefully. Kharif crops are planted in the rainy monsoon (June–July), and Rabi crops are planted in the cool winter (October–November).',
        studentExample:
            'Example: Rice and maize love rain (Kharif), while wheat and chickpeas like cooler weather (Rabi).',
        icon: Icons.wb_sunny_rounded,
      ),
      _StudentMethod(
        title: '3. Natural Fertilizers (Cow Dung & Compost)',
        simpleExplanation:
            'Instead of only using chemicals, farmers mix cow dung, dry leaves, and leftover crop stalks to make rich natural manure (khad).',
        studentExample:
            'Example: Just like healthy home-cooked food keeps you strong, natural compost feeds the soil so crops stay healthy.',
        icon: Icons.compost_rounded,
      ),
      _StudentMethod(
        title: '4. Saving Rainwater (Tanks, Wells & Stepwells)',
        simpleExplanation:
            'In dry areas, villages build ponds, earthen bunds, and stepwells to collect monsoon rain and use it slowly through wells and canals.',
        studentExample:
            'Example: In Rajasthan, farmers save rainwater in underground tanks (tankas) so fields and homes have water even in summer.',
        icon: Icons.water_drop_rounded,
      ),
      _StudentMethod(
        title: '5. Protecting Crops Naturally (Neem & Mixed Farming)',
        simpleExplanation:
            'Farmers spray neem leaf water to keep pests away and grow two or more crops together (mixed cropping) so the farm stays balanced.',
        studentExample:
            'Example: Growing mustard next to wheat helps confuse insects and gives the farmer two harvests from the same field!',
        icon: Icons.eco_rounded,
      ),
      _StudentMethod(
        title: '6. Harvesting & Winnowing with the Wind',
        simpleExplanation:
            'When crops turn golden, families cut them together using sickles. They toss the grain into the wind so heavy seeds fall down and light husks blow away.',
        studentExample:
            'Example: Try blowing gently on dry rice with paper bits—the heavy rice stays while the light bits fly away. That is winnowing!',
        icon: Icons.wind_power_rounded,
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Traditional Indian Farming')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(22),
            child: SizedBox(
              height: 185,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    'assets/images/hero_terraces.jpg',
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) =>
                        Container(color: AgrovaTheme.primaryGreen),
                  ),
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
                  const Padding(
                    padding: EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          'How Indian Farmers\nGrow Food Naturally',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                            height: 1.2,
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          'Simple guide with real-life examples for students',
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
            'For thousands of years, Indian farmers have worked with the monsoon rains, rich soil, and local seeds to feed communities across hills, plains, and drylands.',
            style: theme.textTheme.bodyMedium?.copyWith(height: 1.5),
          ),
          const SizedBox(height: 20),
          Text(
            'Core Farming Methods',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 10),
          _CoreMethodTile(
            icon: Icons.landscape_rounded,
            title: 'Ploughing',
            explanation:
                'Loosening the top soil with a wooden plough pulled by oxen so air, water, and roots can move freely.',
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const PloughingScreen()),
            ),
          ),
          const SizedBox(height: 8),
          _CoreMethodTile(
            icon: Icons.grain_rounded,
            title: 'Sowing',
            explanation:
                'Placing healthy local seeds in neat rows or scattering them by hand at the right depth and season.',
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const SowingScreen()),
            ),
          ),
          const SizedBox(height: 8),
          _CoreMethodTile(
            icon: Icons.water_drop_rounded,
            title: 'Watering',
            explanation:
                'Guiding rainwater, well water, or spring water through small channels or bamboo drips straight to plant roots.',
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const IrrigationScreen()),
            ),
          ),
          const SizedBox(height: 8),
          _CoreMethodTile(
            icon: Icons.wind_power_rounded,
            title: 'Harvesting',
            explanation:
                'Cutting ripe crops by hand, cleaning grain with the wind, and storing it safely in clay pots.',
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const HarvestingScreen()),
            ),
          ),
          const SizedBox(height: 22),
          Text(
            'Step-by-Step Guide',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 10),
          ...methods.map(
            (m) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: AgrovaTheme.softSage,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(m.icon, color: AgrovaTheme.primaryGreen),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              m.title,
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        m.simpleExplanation,
                        style: theme.textTheme.bodyMedium?.copyWith(height: 1.45),
                      ),
                      const SizedBox(height: 10),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AgrovaTheme.softSage.withValues(alpha: 0.7),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          m.studentExample,
                          style: const TextStyle(
                            fontSize: 13,
                            color: AgrovaTheme.deepForestGreen,
                            fontWeight: FontWeight.w600,
                            height: 1.4,
                          ),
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

class _CoreMethodTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String explanation;
  final VoidCallback? onTap;

  const _CoreMethodTile({
    required this.icon,
    required this.title,
    required this.explanation,
    this.onTap,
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AgrovaTheme.softSage,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: AgrovaTheme.primaryGreen, size: 22),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      explanation,
                      style: theme.textTheme.bodyMedium?.copyWith(height: 1.4),
                    ),
                  ],
                ),
              ),
              if (onTap != null)
                const Padding(
                  padding: EdgeInsets.only(top: 10),
                  child: Icon(Icons.chevron_right_rounded, color: AgrovaTheme.primaryGreen),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StudentMethod {
  final String title;
  final String simpleExplanation;
  final String studentExample;
  final IconData icon;

  const _StudentMethod({
    required this.title,
    required this.simpleExplanation,
    required this.studentExample,
    required this.icon,
  });
}
