import 'package:flutter/material.dart';
import '../theme/agrova_theme.dart';

class IrrigationScreen extends StatelessWidget {
  const IrrigationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    const methods = [
      _IrrigationMethod(
        icon: Icons.circle_outlined,
        title: 'Wells & Stepwells',
        explanation:
            'Farmers draw cool groundwater from deep stone wells using simple ropes, pulleys, or water wheels (rahat). Stepwells store rainwater for dry summer months.',
        example:
            'Example: A pulley wheel helps lift a full bucket of water easily to fill small field channels.',
      ),
      _IrrigationMethod(
        icon: Icons.alt_route_rounded,
        title: 'Canals & Earthen Channels',
        explanation:
            'Small mud canals guide river or pond water gently across flat farmland so every row of crops gets enough moisture.',
        example:
            'Example: Farmers open and close tiny mud gates with a spade to send water from one plot to the next.',
      ),
      _IrrigationMethod(
        icon: Icons.water_drop_rounded,
        title: 'Bamboo Drip Irrigation',
        explanation:
            'In hilly areas, hollowed bamboo pipes carry spring water slowly down slopes and drip it straight onto plant roots.',
        example:
            'Example: Instead of flooding the whole garden, each plant gets steady drops right where it needs them.',
      ),
      _IrrigationMethod(
        icon: Icons.savings_outlined,
        title: 'Water Management',
        explanation:
            'Traditional communities save every drop of monsoon rain in village ponds, earthen bunds, and underground tanks (tankas).',
        example:
            'Example: Watering early in the morning or evening stops the hot sun from evaporating water too fast.',
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Traditional Irrigation')),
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
                    'assets/images/hero_terraces.jpg',
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      color: AgrovaTheme.primaryGreen,
                      alignment: Alignment.center,
                      child: const Icon(
                        Icons.water_drop_rounded,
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
                          'Wells, Canals &\nWater Management',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                            height: 1.2,
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          'How traditional farmers save and share water wisely',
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
            'Every drop of water matters on a farm. Long before electric pumps, traditional farmers built smart, eco-friendly systems using gravity, stone, mud, and bamboo.',
            style: theme.textTheme.bodyMedium?.copyWith(height: 1.5),
          ),
          const SizedBox(height: 18),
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
                        m.explanation,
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
                          m.example,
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

class _IrrigationMethod {
  final IconData icon;
  final String title;
  final String explanation;
  final String example;

  const _IrrigationMethod({
    required this.icon,
    required this.title,
    required this.explanation,
    required this.example,
  });
}
