import 'package:flutter/material.dart';
import '../data/agrova_data.dart';
import 'activity_checklist_screen.dart';
import 'farming_facts_screen.dart';
import 'farming_festivals_screen.dart';
import 'farming_gallery_screen.dart';
import 'pongal_festival_screen.dart';
import 'tamil_nadu_culture_screen.dart';

class CalendarScreen extends StatelessWidget {
  const CalendarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Culture Calendar')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
        children: [
          Text(
            'Follow the agricultural year—from monsoon sowing songs to winter harvest feasts.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 14),
          Card(
            color: theme.colorScheme.primaryContainer,
            child: ListTile(
              leading: const Icon(Icons.temple_hindu_rounded),
              title: const Text(
                'Tamil Nadu Farming Culture',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
              subtitle: const Text('Traditional crops, erys & Pongal celebrations'),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const TamilNaduCultureScreen(),
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Card(
            color: theme.colorScheme.secondaryContainer,
            child: ListTile(
              leading: const Icon(Icons.wb_sunny_rounded),
              title: const Text(
                'Pongal Festival',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
              subtitle: const Text('Harvest festival, farmers & traditional celebrations'),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const PongalFestivalScreen(),
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Card(
            color: theme.colorScheme.primaryContainer,
            child: ListTile(
              leading: const Icon(Icons.celebration_rounded),
              title: const Text(
                'Farming Festivals',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
              subtitle: const Text('Traditional festivals, village culture & descriptions'),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const FarmingFestivalsScreen(),
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Card(
            color: theme.colorScheme.secondaryContainer,
            child: ListTile(
              leading: const Icon(Icons.photo_library_rounded),
              title: const Text(
                'Farming Images',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
              subtitle: const Text('Gallery of farmers, crops, fields & traditional tools'),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const FarmingGalleryScreen(),
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Card(
            color: theme.colorScheme.primaryContainer,
            child: ListTile(
              leading: const Icon(Icons.lightbulb_rounded),
              title: const Text(
                'Farming Facts',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
              subtitle: const Text('Short & simple facts about agriculture and farmers'),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const FarmingFactsScreen(),
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Card(
            color: theme.colorScheme.secondaryContainer,
            child: ListTile(
              leading: const Icon(Icons.checklist_rounded),
              title: const Text(
                'Activity Checklist',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
              subtitle: const Text('Simple farming tradition activities to complete'),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const ActivityChecklistScreen(),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          ...AgrovaData.calendarEvents.map(
            (event) => Padding(
              padding: const EdgeInsets.only(bottom: 14),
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
                              color: event.color.withValues(alpha: 0.14),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(event.icon, color: event.color),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  event.seasonName,
                                  style: theme.textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                Text(
                                  '${event.monthRange} · ${event.region}',
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: theme.colorScheme.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: event.color.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          'Festival: ${event.festival}',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: event.color,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        event.activity,
                        style: theme.textTheme.bodyMedium?.copyWith(height: 1.4),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        event.culturalMeaning,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                          fontStyle: FontStyle.italic,
                          height: 1.4,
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
