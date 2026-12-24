import 'package:flutter/material.dart';
import '../theme/agrova_theme.dart';

class FarmingFactsScreen extends StatefulWidget {
  const FarmingFactsScreen({super.key});

  @override
  State<FarmingFactsScreen> createState() => _FarmingFactsScreenState();
}

class _FarmingFactsScreenState extends State<FarmingFactsScreen> {
  String _selectedTopic = 'All';

  static const List<String> _topics = [
    'All',
    'Farmers',
    'Crops',
    'Soil & Water',
    'Nature',
  ];

  static const List<_FarmingFact> _facts = [
    _FarmingFact(
      topic: 'Farmers',
      title: 'Farmers Feed the World',
      fact: 'Every meal we eat starts with a farmer’s hard work.',
      icon: Icons.groups_rounded,
      color: AgrovaTheme.primaryGreen,
    ),
    _FarmingFact(
      topic: 'Crops',
      title: 'Rice Feeds Billions',
      fact: 'More than half of the world eats rice every day.',
      icon: Icons.rice_bowl_rounded,
      color: AgrovaTheme.earthBrown,
    ),
    _FarmingFact(
      topic: 'Soil & Water',
      title: 'Living Soil',
      fact: 'One spoon of healthy soil holds more living things than people on Earth.',
      icon: Icons.layers_rounded,
      color: Color(0xFF6D4C41),
    ),
    _FarmingFact(
      topic: 'Nature',
      title: 'Bees Help Crops Grow',
      fact: 'Bees carry pollen between flowers so fruits and vegetables can grow.',
      icon: Icons.hive_rounded,
      color: Color(0xFF975A16),
    ),
    _FarmingFact(
      topic: 'Crops',
      title: 'Hardy Millets',
      fact: 'Millets need very little rainwater and grow well in dry land.',
      icon: Icons.grain_rounded,
      color: Color(0xFF2E6F40),
    ),
    _FarmingFact(
      topic: 'Soil & Water',
      title: 'Rainwater Tanks',
      fact: 'Old village tanks store monsoon rain for dry summer months.',
      icon: Icons.water_drop_rounded,
      color: Color(0xFF2B6CB0),
    ),
    _FarmingFact(
      topic: 'Farmers',
      title: 'Early Morning Start',
      fact: 'Most farmers wake up before sunrise to water and tend their fields.',
      icon: Icons.wb_sunny_rounded,
      color: Color(0xFFB83227),
    ),
    _FarmingFact(
      topic: 'Nature',
      title: 'Earthworms Are Helpers',
      fact: 'Earthworms dig tiny tunnels that bring air and water into the soil.',
      icon: Icons.eco_rounded,
      color: Color(0xFF558B2F),
    ),
    _FarmingFact(
      topic: 'Crops',
      title: 'Many Rice Varieties',
      fact: 'India once grew thousands of native rice types in many colors and tastes.',
      icon: Icons.grass_rounded,
      color: AgrovaTheme.primaryGreen,
    ),
    _FarmingFact(
      topic: 'Soil & Water',
      title: 'Terrace Farming',
      fact: 'Step-like fields on hills stop rainwater from washing good soil away.',
      icon: Icons.terrain_rounded,
      color: Color(0xFF4E342E),
    ),
    _FarmingFact(
      topic: 'Farmers',
      title: 'Cattle Help on Farms',
      fact: 'Cows and oxen help plough land and give natural compost for crops.',
      icon: Icons.pets_rounded,
      color: AgrovaTheme.earthBrown,
    ),
    _FarmingFact(
      topic: 'Nature',
      title: 'Natural Compost',
      fact: 'Dry leaves and farm waste break down into rich food for plants.',
      icon: Icons.recycling_rounded,
      color: Color(0xFF2E6F40),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final filtered = _selectedTopic == 'All'
        ? _facts
        : _facts.where((f) => f.topic == _selectedTopic).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Farming Facts')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AgrovaTheme.primaryGreen, AgrovaTheme.deepForestGreen],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Icon(
                    Icons.lightbulb_rounded,
                    color: Colors.white,
                    size: 28,
                  ),
                ),
                const SizedBox(width: 14),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Did You Know?',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Short and simple facts about farmers, crops, soil, and nature.',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 13,
                          height: 1.35,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          SizedBox(
            height: 40,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _topics.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (_, index) {
                final topic = _topics[index];
                return ChoiceChip(
                  label: Text(topic),
                  selected: topic == _selectedTopic,
                  onSelected: (_) => setState(() => _selectedTopic = topic),
                );
              },
            ),
          ),
          const SizedBox(height: 14),
          ...filtered.asMap().entries.map((entry) {
            final idx = entry.key + 1;
            final item = entry.value;
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        backgroundColor: item.color.withValues(alpha: 0.14),
                        child: Icon(item.icon, color: item.color, size: 22),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    '#$idx  ${item.title}',
                                    style: theme.textTheme.titleSmall?.copyWith(
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AgrovaTheme.softSage,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    item.topic,
                                    style: const TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w700,
                                      color: AgrovaTheme.deepForestGreen,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(
                              item.fact,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                height: 1.4,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}

class _FarmingFact {
  final String topic;
  final String title;
  final String fact;
  final IconData icon;
  final Color color;

  const _FarmingFact({
    required this.topic,
    required this.title,
    required this.fact,
    required this.icon,
    required this.color,
  });
}
