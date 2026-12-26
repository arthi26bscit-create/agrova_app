# Agrova – Farming Traditions

**Agrova** is an offline-first mobile application built with Flutter that introduces traditional Indian farming practices, agricultural culture, harvest festivals (including Pongal), farming facts, interactive quizzes, and hands-on learning activities.

---

## Application Details

| Field | Value |
| :--- | :--- |
| **Application Name** | Agrova – Farming Traditions |
| **Application ID** | `com.example.agrova_farming_traditions` |
| **Package / Pub Name** | `agrova_farming_traditions` |
| **Version** | `1.0.0+1` |
| **Platform** | Android (Release APK: `apk/agrova-release.apk`) |
| **Mode** | Offline-First (no internet required after installation) |

---

## End Users

- **Students & Learners:** Exploring traditional agriculture, crops, and rural heritage in a simple, easy-to-read format.
- **Educators & Parents:** Using structured guides, facts, image galleries, and quizzes as visual teaching aids.
- **Farming Enthusiasts & General Public:** Interested in sustainable farming methods, native seeds, and harvest festivals like Pongal.
- **Rural Communities:** Preserving and sharing traditional agricultural wisdom and village culture with younger generations.

---

## Tech Stack

| Layer | Technology |
| :--- | :--- |
| **UI Framework** | Flutter 3.50.4 (Material Design 3) |
| **Programming Language** | Dart 3.14.4 |
| **Theme & Styling** | Custom `AgrovaTheme` (Light & Dark themes using natural green, white, and earth brown palette) |
| **State Management** | Flutter StatefulWidgets (`setState`) with `IndexedStack` navigation shell |
| **Data Storage** | Local in-memory Dart data models (`lib/data/agrova_data.dart`, `lib/models/tradition_models.dart`) |
| **Media & Assets** | Bundled local images in `Source-Code/assets/images/` with `errorBuilder` fallbacks |
| **Build System** | Gradle (Android SDK, Kotlin JVM Target 17, Java 17) |
| **Testing & Linting** | `flutter_test`, `flutter_lints` (`^3.0.0`) |

---

## Workflow

1. **Launch App:** User opens Agrova and lands directly on the **Home** tab with quick access to featured traditions, **Categories**, **Search**, and **Saved** bookmarks.
2. **Browse & Search:**
   - Use **Traditions** tab to explore step-by-step traditional farming guides (Ploughing, Sowing, Irrigation, Harvesting).
   - Use **Categories** to filter all topics and pages by category (`Ploughing & Soil`, `Sowing & Seeds`, `Irrigation & Water`, `Harvesting & Tools`, `Festivals & Culture`, `Guides & Images`).
   - Use **Search** to find any tradition, festival, crop, or page instantly.
3. **Explore Culture & Media:**
   - Open the **Culture** tab to visit **Tamil Nadu Farming Culture**, **Pongal Festival**, **Farming Festivals**, **Farming Images Gallery**, **Farming Facts**, and the **Activity Checklist**.
4. **Learn & Assess:**
   - Take the multiple-choice quiz in the **Quiz** tab (4 options per question with instant feedback and explanations).
   - View total marks, percentage, and correct answers review on the **Quiz Score** page.
   - Mark completed hands-on farming tasks in the **Activity Checklist**.
5. **About Agrova:** Visit the **About** tab to understand the mission of preserving farming traditions and review project details.

---

## Tech Flow

```text
User Interaction (Tap / Search / Filter / Check / Answer)
        │
        ▼
Presentation Layer (Flutter Screens & Material 3 Widgets)
        │
        ├──► Navigation Shell (`AgrovaShell` with `IndexedStack` & `NavigationBar`)
        │       └──► Pushes detail routes via `Navigator.of(context).push(...)`
        │
        ├──► State Updates (`setState`)
        │       ├── Saved bookmarks (`_savedIds`)
        │       ├── Search query & category filters
        │       ├── Quiz answers & score calculation
        │       └── Activity checklist completion status
        │
        ▼
Local Data & Assets Layer
        ├── `AgrovaData` (traditions, categories, calendar events, quiz questions)
        └── Bundled images (`assets/images/*.jpg`)
```

---

## System Architecture

```mermaid
flowchart TD
    A["AgrovaApp (main.dart)"] --> B["AgrovaTheme (Light / Dark Material 3)"]
    A --> C["AgrovaShell (Bottom NavigationBar + IndexedStack)"]

    C --> D["HomeScreen"]
    C --> E["ExploreScreen (Traditions)"]
    C --> F["CalendarScreen (Culture)"]
    C --> G["QuizScreen"]
    C --> H["AboutScreen"]

    D --> D1["CategoriesScreen"]
    D --> D2["SearchScreen"]
    D --> D3["SavedScreen"]

    E --> E1["IndianFarmingScreen"]
    E --> E2["TraditionDetailScreen"]

    F --> F1["TamilNaduCultureScreen"]
    F --> F2["PongalFestivalScreen"]
    F --> F3["FarmingFestivalsScreen"]
    F --> F4["FarmingGalleryScreen"]
    F --> F5["FarmingFactsScreen"]
    F --> F6["ActivityChecklistScreen"]

    G --> G1["QuizScoreScreen"]

    D & E & F & G --> I["Local Data Layer (AgrovaData + tradition_models.dart)"]
    D & E & F & H --> J["Local Assets (assets/images/)"]
```

### Architecture Layers
- **Presentation Layer (`lib/screens/`, `lib/theme/`):** All UI screens, custom theme definitions, responsive Material 3 cards, chips, and dialogs.
- **Navigation Layer (`lib/main.dart`):** Central `AgrovaShell` manages the 5 primary tabs via `IndexedStack` (preserving scroll and state) and routes sub-pages using `MaterialPageRoute`.
- **Data Layer (`lib/data/`, `lib/models/`):** Strongly typed Dart models (`FarmingTradition`, `CalendarEvent`, `QuizQuestion`) and static offline datasets.
- **Asset Layer (`assets/images/`):** Local bundled photography (e.g., `agrova_logo.jpg`, `pongal_pot.jpg`, `mattu_pongal.jpg`, `harvest_culture.jpg`, `heirloom_seeds.jpg`, `hero_terraces.jpg`).
- **Build Layer (`android/`, `pubspec.yaml`):** Gradle configuration targeting Android with `applicationId = "com.example.agrova_farming_traditions"` and release APK output at `apk/agrova-release.apk`.
