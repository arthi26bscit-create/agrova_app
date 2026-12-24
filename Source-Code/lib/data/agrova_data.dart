import 'package:flutter/material.dart';
import '../models/tradition_models.dart';

class AgrovaData {
  static const List<String> categories = [
    'All',
    'Irrigation',
    'Soil Care',
    'Harvest',
    'Seeds',
    'Livestock',
  ];

  static const List<FarmingTradition> traditions = [
    FarmingTradition(
      id: 'terrace-farming',
      title: 'Step-Terrace Paddy Farming',
      region: 'Himalayan & Western Ghats Foothills',
      category: 'Irrigation',
      season: 'Monsoon (June–September)',
      summary:
          'Carved hillside terraces slow monsoon runoff and create natural flood-irrigated beds for rice and millet.',
      description:
          'For generations, hill communities have shaped steep slopes into flat, curved steps reinforced with dry-stone walls. Gravity guides spring and rainwater gently from the highest terrace down to the valley floor, preventing erosion while keeping every bed evenly hydrated.',
      keySteps: [
        'Trace natural contour lines across the hillside before cutting terraces.',
        'Build dry-stone retaining walls that allow excess water to seep through safely.',
        'Channel mountain springs into the top bed and step water down with wooden gates.',
        'Transplant rice seedlings together during community planting days.',
      ],
      culturalNote:
          'Terrace repair and transplanting are traditionally done as shared village labor (often accompanied by folk songs that keep the planting rhythm steady).',
      icon: Icons.terrain_rounded,
      accentColor: Color(0xFF2E6F40),
      readMinutes: 4,
      imagePath: 'assets/images/hero_terraces.jpg',
    ),
    FarmingTradition(
      id: 'zero-budget-compost',
      title: 'Natural Leaf & Cow-Dung Composting',
      region: 'Rural Plains & Deccan Plateau',
      category: 'Soil Care',
      season: 'Year-Round',
      summary:
          'Fermented farm waste, neem leaves, and indigenous cow dung rebuild living soil without synthetic inputs.',
      description:
          'Traditional soil stewards treat the earth as a living community. Layered pits of dried leaves, crop residue, wood ash, and cow dung are kept moist and turned regularly to produce dark, crumbly humus that holds moisture through dry spells.',
      keySteps: [
        'Collect dry crop stalks, fallen neem leaves, and kitchen greens.',
        'Layer green matter and brown matter with a thin slurry of cow dung and water.',
        'Cover the pit with jute sacks or mud to retain warmth and moisture.',
        'Turn the pile every two weeks until it smells earthy and fresh.',
      ],
      culturalNote:
          'In many farming households, the compost pit is honored alongside the granary as the true source of the next season’s abundance.',
      icon: Icons.compost_rounded,
      accentColor: Color(0xFF6D4C41),
      readMinutes: 3,
    ),
    FarmingTradition(
      id: 'heirloom-seed-saving',
      title: 'Heirloom Seed Saving & Earthen Jars',
      region: 'Central & Southern Villages',
      category: 'Seeds',
      season: 'Post-Harvest',
      summary:
          'Sun-dried heritage seeds stored with neem leaves and wood ash stay viable and pest-free across seasons.',
      description:
          'Before commercial packets, families preserved resilient local varieties of millet, pulses, and rice by selecting the healthiest plants in the field. After sun-drying, seeds are sealed inside breathable clay pots lined with ash and dried neem to keep humidity and weevils away.',
      keySteps: [
        'Mark vigorous, disease-free plants in the field before the main harvest.',
        'Dry harvested seed heads in gentle morning sun until completely crisp.',
        'Mix seeds lightly with dried neem leaves and sieved wood ash.',
        'Seal in earthen pots with cow-dung paste and store in a cool, dark corner.',
      ],
      culturalNote:
          'Village seed fairs let farmers exchange heirloom grains, sharing not just seeds but stories of drought tolerance and family recipes.',
      icon: Icons.grain_rounded,
      accentColor: Color(0xFFC68B2C),
      readMinutes: 4,
      imagePath: 'assets/images/heirloom_seeds.jpg',
    ),
    FarmingTradition(
      id: 'bamboo-drip',
      title: 'Bamboo Drip Irrigation',
      region: 'Northeast Hills',
      category: 'Irrigation',
      season: 'Winter & Dry Season',
      summary:
          'Hollowed bamboo pipes carry spring water over rocky terrain to deliver precise drops to plant roots.',
      description:
          'Using zero metal or plastic, farmers join bamboo stems of decreasing diameter to divert hill streams over long distances. At the final stretch, water drips slowly—around 20 to 80 drops per minute—directly near the roots of betel leaf, pepper, and vegetables.',
      keySteps: [
        'Select mature bamboo poles and clear out the inner nodes.',
        'Elevate the main channels on forked wooden supports along the slope.',
        'Carve small notches at junctions to split water evenly between rows.',
        'Angle the final narrow pipe directly over each plant’s root zone.',
      ],
      culturalNote:
          'Crafted entirely from renewable forest materials, bamboo channels are maintained cooperatively by neighboring families.',
      icon: Icons.water_drop_rounded,
      accentColor: Color(0xFF1F7A8C),
      readMinutes: 3,
    ),
    FarmingTradition(
      id: 'mixed-intercropping',
      title: 'Companion & Multi-Layer Cropping',
      region: 'Traditional Dryland Farms',
      category: 'Soil Care',
      season: 'Kharif / Monsoon',
      summary:
          'Growing tall cereals, climbing beans, and ground-hugging squash together protects soil and reduces pests.',
      description:
          'Rather than planting a single crop across a whole field, traditional farmers weave diverse crops together. Deep-rooted pulses fix nitrogen, tall millet provides shade and support, and broad-leafed gourds shield the soil from harsh sun and heavy rain.',
      keySteps: [
        'Pair a sturdy cereal (like sorghum or maize) with a nitrogen-fixing legume.',
        'Add a low-growing vine or herb along the borders to retain moisture.',
        'Harvest each crop in staggered waves so the field always gives food.',
        'Return stalks and vines as mulch to protect soil between seasons.',
      ],
      culturalNote:
          'This method reflects a deep cultural belief in diversity: if one crop faces erratic rain, the others still feed the household.',
      icon: Icons.eco_rounded,
      accentColor: Color(0xFF3E7C4B),
      readMinutes: 4,
    ),
    FarmingTradition(
      id: 'threshing-harvest',
      title: 'Community Harvest & Winnowing',
      region: 'Agricultural Heartlands',
      category: 'Harvest',
      season: 'Autumn & Winter',
      summary:
          'Hand-woven winnowing trays use the afternoon breeze to gently separate golden grain from light chaff.',
      description:
          'When grain reaches maturity, families gather with curved sickles to cut the stalks and bundle them into sheaves. After threshing on a clean, mud-plastered courtyard, grain is tossed into the wind from bamboo trays so the heavier kernels fall cleanly onto woven mats.',
      keySteps: [
        'Plaster and dry a flat courtyard floor to keep harvested grain clean.',
        'Bundle and thresh dry sheaves in the cool morning hours.',
        'Pour grain slowly from shoulder height during a steady afternoon breeze.',
        'Collect the clean grain and store chaff separately as cattle fodder.',
      ],
      culturalNote:
          'The end of winnowing marks thanksgiving—freshly husked grain is cooked into sweet offerings shared with neighbors and farm animals.',
      icon: Icons.wind_power_rounded,
      accentColor: Color(0xFFB85D3B),
      readMinutes: 3,
      imagePath: 'assets/images/harvest_culture.jpg',
    ),
    FarmingTradition(
      id: 'draft-livestock',
      title: 'Indigenous Cattle & Courtyard Care',
      region: 'Pastoral & Mixed Farms',
      category: 'Livestock',
      season: 'Year-Round',
      summary:
          'Local cattle breeds are valued as gentle partners that pull wooden plows and enrich the soil.',
      description:
          'Traditional farms integrate animals and crops in a closed loop. Draft oxen till the soil with minimal compaction, while crop residues become nutritious fodder. In return, manure fertilizes the fields and provides fuel for village hearths.',
      keySteps: [
        'Feed cattle dry straw balanced with fresh green fodder and mineral salt.',
        'Rotate grazing across fallow fields so manure fertilizes future crops.',
        'Keep shelters well-ventilated with earthy floors for comfort.',
        'Rest animals during peak afternoon heat and bathe them regularly.',
      ],
      culturalNote:
          'During harvest festivals, cattle are bathed, painted with natural turmeric and rice-flour patterns, and honored with garlands.',
      icon: Icons.pets_rounded,
      accentColor: Color(0xFF8D6E63),
      readMinutes: 3,
    ),
  ];

  static const List<SeasonalEvent> calendarEvents = [
    SeasonalEvent(
      monthRange: 'Jan – Feb',
      seasonName: 'Winter Harvest',
      festival: 'Pongal / Makar Sankranti',
      region: 'Pan-Regional',
      activity: 'Harvesting sugarcane, turmeric, and winter paddy; storing grain.',
      culturalMeaning:
          'A joyful thanksgiving to the sun, rain, and cattle for nourishing the community through the year.',
      color: Color(0xFFC68B2C),
      icon: Icons.wb_sunny_rounded,
    ),
    SeasonalEvent(
      monthRange: 'Mar – May',
      seasonName: 'Pre-Monsoon Prep',
      festival: 'Baisakhi / Vishu',
      region: 'Plains & Coastal Belt',
      activity: 'Plowing fallow fields, repairing bunds, and spreading aged compost.',
      culturalMeaning:
          'Marks the agricultural new year, celebrating fresh beginnings and shared readiness for the rains.',
      color: Color(0xFFB85D3B),
      icon: Icons.agriculture_rounded,
    ),
    SeasonalEvent(
      monthRange: 'Jun – Aug',
      seasonName: 'Monsoon Sowing',
      festival: 'Raja / Ashadi Sowing Rites',
      region: 'Eastern & Central Villages',
      activity: 'Transplanting paddy, sowing millets, and opening irrigation channels.',
      culturalMeaning:
          'Honors the earth as it softens with the first rains; communities sing folk melodies during planting.',
      color: Color(0xFF2E6F40),
      icon: Icons.thunderstorm_rounded,
    ),
    SeasonalEvent(
      monthRange: 'Sep – Dec',
      seasonName: 'Autumn & Thanksgiving',
      festival: 'Onam / Nuakhai',
      region: 'Southern & Eastern Hills',
      activity: 'Tasting the first new rice, winnowing, and heirloom seed saving.',
      culturalMeaning:
          'Families share the very first grain of the harvest in a communal feast before storing the rest.',
      color: Color(0xFF1F7A8C),
      icon: Icons.celebration_rounded,
    ),
  ];

  static const List<QuizQuestion> quizQuestions = [
    QuizQuestion(
      question: 'Why do hill farmers build step-terraces along natural contour lines?',
      options: [
        'To slow water runoff and prevent soil erosion',
        'To make the hills look taller from afar',
        'To block sunlight from reaching the soil',
        'To dry out the soil faster during monsoons',
      ],
      correctIndex: 0,
      explanation:
          'Contour terraces slow down heavy monsoon water so it gently soaks into each paddy bed instead of washing away topsoil.',
    ),
    QuizQuestion(
      question: 'Which natural materials are commonly mixed with heirloom seeds in clay pots to deter pests?',
      options: [
        'Salt and refined oil',
        'Dried neem leaves and wood ash',
        'Wet mud and fresh grass',
        'Sugar and vinegar',
      ],
      correctIndex: 1,
      explanation:
          'Dried neem leaves act as a natural repellent, while wood ash absorbs excess moisture that could attract mold or insects.',
    ),
    QuizQuestion(
      question: 'What is the main advantage of companion (multi-layer) cropping?',
      options: [
        'It requires only one harvest day per year',
        'It removes all insects from the region',
        'It protects soil, fixes nutrients, and reduces crop failure risk',
        'It uses more synthetic fertilizer',
      ],
      correctIndex: 2,
      explanation:
          'Mixing cereals, legumes, and low vines builds biodiversity, adds natural nitrogen to soil, and ensures resilient harvests.',
    ),
    QuizQuestion(
      question: 'How does traditional winnowing separate clean grain from chaff?',
      options: [
        'By soaking the grain in boiling water',
        'By tossing grain from woven trays in a steady breeze',
        'By freezing the harvest overnight',
        'By burying the grain in sand',
      ],
      correctIndex: 1,
      explanation:
          'Heavy grain kernels fall straight down onto the woven mat while the lighter husks are carried aside by the wind.',
    ),
    QuizQuestion(
      question: 'What is a key feature of bamboo drip irrigation in hill regions?',
      options: [
        'It uses electric pumps at every terrace',
        'It relies on plastic hoses buried deep underground',
        'It uses gravity and hollowed bamboo to drip water directly near roots',
        'It floods the entire hillside at once',
      ],
      correctIndex: 2,
      explanation:
          'Bamboo drip systems use zero electricity and guide spring water gently to plant roots using renewable local bamboo.',
    ),
    QuizQuestion(
      question: 'Which day of Pongal is dedicated to honoring farm cattle?',
      options: [
        'Bhogi Pongal',
        'Thai Pongal',
        'Mattu Pongal',
        'Kaanum Pongal',
      ],
      correctIndex: 2,
      explanation:
          'On Mattu Pongal, farmers bathe, decorate, and feed cows and oxen to thank them for helping plough the fields.',
    ),
    QuizQuestion(
      question: 'What does the Tamil word "Pongal" mean?',
      options: [
        'To plant seeds',
        'To boil over',
        'To dig a well',
        'To weave a basket',
      ],
      correctIndex: 1,
      explanation:
          'Pongal means "to boil over," symbolizing abundance, prosperity, and joy in every farming household.',
    ),
    QuizQuestion(
      question: 'Why are millets like ragi and kambu great for dryland farming?',
      options: [
        'They need very little rainwater to grow',
        'They only grow inside flooded rivers',
        'They cannot survive in warm weather',
        'They require electric pumps every day',
      ],
      correctIndex: 0,
      explanation:
          'Traditional millets are hardy, nutritious grains that thrive in dry regions using very little rainwater.',
    ),
  ];
}
