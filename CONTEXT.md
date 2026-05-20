# WordQuest AI — Project Context

> **Purpose:** This file is the single source of truth for any AI model, agent, or developer picking up this project. Read this FIRST before making any changes.
>
> **Last Updated:** 2026-04-15 (v2 — after Phase 0 completion)
> **Related Docs:** `DESIGN.md` (visual tokens), `ROADMAP.md` (implementation phases)

---

## 1. What Is This Project?

**WordQuest AI** is a mobile-first Flutter word search game with AI-powered puzzle generation. The player enters a topic (e.g., "Cyberpunk Literature"), an AI generates a custom word grid with thematic clues, and the player swipes to find hidden words. It features a scoring system, energy/currency economy, and a premium dark "Neon Lexicon" visual identity.

### Target Platforms
- **Primary:** Mobile (iOS + Android) via Flutter
- **Secondary:** Web (Flutter Web / Wasm) — possible future target

### App Flow (4 Screens)
```
Home (Topic Entry) → AI Loading → Main Game → Victory Results
```

### Build Tooling
- **FVM** (Flutter Version Management) — uses Flutter **3.41.0**
- All Flutter/Dart commands MUST be prefixed with `fvm`: `fvm flutter run`, `fvm flutter analyze`, etc.

---

## 2. Tech Stack

| Layer | Technology | Notes |
|---|---|---|
| Framework | Flutter 3.41.0 via FVM (SDK ^3.11.0) | Dart-based, cross-platform |
| State Management | `flutter_bloc` / `Cubit` (^9.1.1) | One cubit per feature |
| Grid Rendering | `CustomPainter` | High-perf canvas for the word grid |
| Fonts | `google_fonts` (^6.2.1) | Space Grotesk + Plus Jakarta Sans — runtime loaded |
| Design System | "The Neon Lexicon" (`DESIGN.md`) | Dark-first, editorial, glassmorphic |
| Routing | `go_router` (^15.1.2) | Added but not yet wired |
| AI Backend | Not yet implemented | Planned: topic → grid + words + clues |
| Persistence | Not yet implemented | Planned: Hive or SharedPreferences |

---

## 3. Project Structure

```
lib/
├── main.dart                          # App entry point, dark theme, using MaterialApp.router
├── core/
│   ├── config/
│   │   └── app_routes.dart            # ✅ GoRouter configuration
│   ├── theme/
│   │   └── app_theme.dart             # ✅ Centralized dark ThemeData with full ColorScheme
│   └── utils/
│       ├── app_colors.dart            # ✅ "Neon Lexicon" dark palette (23 tokens)
│       ├── app_text_styles.dart       # ✅ GoogleFonts — Space Grotesk + Plus Jakarta Sans (8 styles)
│       └── app_spacing.dart           # ✅ Spacing + rounding constants
├── core/
│   ├── di/
│   │   └── injection_container.dart   # ✅ get_it registrations
│   ├── errors/
│   │   └── failures.dart              # ✅ typed Failure classes
│   ├── router/
│   │   ├── app_router.dart            # ✅ composed GoRouter setup
│   │   ├── app_routes.dart            # ✅ named route constants
│   │   └── not_found_screen.dart      # ✅ dedicated 404 screen
│   ├── usecases/
│   │   └── use_case.dart              # ✅ shared use-case contract
│   └── widgets/
│       ├── app_bottom_nav.dart        # ✅ shared shell navigation
│       └── gradient_button.dart       # ✅ primary CTA
└── features/
    ├── app_shell/
    ├── clues/
    ├── game/
    ├── home/
    ├── library/
    ├── loading/
    ├── results/
    └── stats/
```

### Planned Folders (Not Yet Created)
```
lib/
├── core/
│   └── widgets/
│       ├── gradient_button.dart       # Primary CTA with gradient
│       └── app_bottom_nav.dart        # Extractable bottom navigation
├── features/
│   ├── home/                          # Topic entry screen
│   ├── loading/                       # AI generation loading screen
│   ├── results/                       # Victory/results screen
│   └── economy/                       # Energy + currency system
```

---

## 4. Current State (What Works Today)

### ✅ Fully Working
- **Four-screen flow** — Home -> Loading -> App shell game flow -> Results
- **Named GoRouter setup** with a dedicated app shell and placeholder Clues / Stats / Library tabs
- **Dependency injection** via `get_it` for data source, repository, use case, and `GameCubit`
- **7×7 mock puzzle** with letters: FLUTTER, DART, CODE, GAME embedded
- **Drag-to-select** — pan gestures map to cell indices
- **Line validation** — only horizontal, vertical, and diagonal selections allowed
- **Word matching** — forward + reverse word detection
- **Found word tracking** — matched cells stay highlighted, clue cards update
- **Live timer** — elapsed time increments inside `GameCubit`
- **CustomPainter rendering** — entire grid drawn on canvas (no widget tree overhead)
- **Dark theme** — "Neon Lexicon" palette applied globally via `AppTheme.dark`
- **Google Fonts** — Space Grotesk + Plus Jakarta Sans loaded at runtime
- **AI Clue Cards** — numbered descriptions with letter count + difficulty stars
- **Found Word Banner** — animated reveal banner (slides up, holds 2.5s, auto-dismisses)
- **Results summary** — stat cards, best-word chips, and replay CTA

### ⚠️ Partially Working
- **Currency** — displayed visually but still static, no economy feature module yet
- **Loading animation** — polished enough for flow wiring, but still mock-driven
- **Results scoring** — derived from placeholder formulas, not a real scoring engine yet

### ❌ Not Yet Built
- AI puzzle generation backend
- Scoring system
- Energy/currency system
- Persistence

---

## 5. Design System Quick Reference

> Full specification in `DESIGN.md`. This is a cheat sheet.

### Color Palette (Dark Mode — Primary Environment)

| Token | Hex | Usage |
|---|---|---|
| `primary` | `#44f693` | Neon green — selected tiles, CTAs, accents |
| `primaryContainer` | `#00d97a` | Gradient endpoint for buttons |
| `secondaryContainer` | `#0375b2` | Secondary buttons, steel blue |
| `tertiaryContainer` | `#faaf00` | Found word tiles, rewards, gold accent |
| `surface` | `#0f1417` | Page background |
| `surfaceContainerLowest` | `#0a0f12` | Grid background (deepest inset) |
| `surfaceContainer` | `#1b2023` | UI panels, clue cards |
| `surfaceContainerHigh` | `#262b2e` | Grid tile default background, timer pill |
| `surfaceContainerHighest` | `#313539` | Active modals/drawers |
| `onSurface` | `#dfe3e7` | Body text (light on dark) |
| `onPrimary` | `#00391c` | Text on primary green |
| `onSurfaceVariant` | `#bec8cd` | Muted/secondary text |
| `outlineVariant` | `#3c4a3e` | Ghost borders @15% opacity |

### Typography

| Style | Font | Size | Use |
|---|---|---|---|
| `displayLg` | Space Grotesk | 56px / Bold | Score milestones |
| `headlineMd` | Space Grotesk | 28px / W700 | Level titles, category names |
| `headlineSm` | Space Grotesk | 22px / W600 | Found word banner text |
| `titleMd` | Plus Jakarta Sans | 18px / W600 | Section headers |
| `bodyMd` | Plus Jakarta Sans | 14px / lh 1.6 | Clue descriptions |
| `labelMd` | Plus Jakarta Sans | 12px / W500 | Metadata, letter counts |
| `labelSm` | Plus Jakarta Sans | 10px / W500 | Micro-labels |
| `gridLetter` | Space Grotesk | 20px / W700 | Word grid cell letters |

### Core Rules
1. **No 1px borders** — use tonal background shifts only
2. **No drop shadows** — use tinted ambient shadows (4% opacity, 24px blur)
3. **No pure black/white** — use `surface` / `onSurface` tokens
4. **Glassmorphism** for floating elements — 60% opacity + 12px backdrop blur
5. **Gradient buttons** — primary: 135° from `primary` to `primaryContainer`
6. **Asymmetric margins** — 24px left, 32px right for editorial feel
7. **No word chips** — use ClueCard (descriptions) + FoundWordBanner (reveal)

---

## 6. Key Architecture Decisions

### State Management: Cubit (not full BLoC)
- Using `Cubit` for simpler method-based state transitions (no event classes)
- One cubit per feature (currently: `GameCubit`)
- State is immutable with `copyWith` pattern
- `clearStartIndex` / `clearLastFoundWord` bool flag pattern in `copyWith` to handle nullable field resets

### Grid: CustomPainter (not Widget tree)
- The word grid is rendered via `CustomPainter`, NOT a `GridView` or nested widgets
- This is a deliberate performance choice — dragging over 49+ cells would cause excessive rebuilds with widgets
- `WordSearchGridStyle` is injected to decouple visual tokens from the grid widget (Open/Closed Principle)
- Touch handling: `GestureDetector` → local position → calculate cell index from coordinates

### Style Injection Pattern
```dart
// The grid widget doesn't know about AppColors. The page injects style:
WordSearchGrid(
  style: WordSearchGridStyle(
    getBackgroundColor: (index) => /* token logic here */,
    getTextStyle: (index) => /* token logic here */,
    getRadius: (index) => /* token logic here */,
  ),
)
```
**Why:** Keeps `WordSearchGrid` reusable and testable. Changing the design system only requires editing the style injection in `game_screen.dart`, not the widget itself.

### Selection Logic (GameCubit)
1. `startSelection(index)` — clears previous selection, marks cell as selected, records `startIndex`, dismisses any banner
2. `updateSelection(currentIndex)` — validates line direction (H/V/diagonal), calculates all cells in path, updates selection
3. `submitSelection()` — builds word string (forward + reverse), checks against `targetWords`, marks cells as matched, marks corresponding `ClueEntity` as found, sets `lastFoundWord` for banner
4. `dismissFoundWordBanner()` — clears `lastFoundWord` (called after banner animation completes)

### Clue UX (not Word Chips)
- The Stitch design does NOT show target words directly. Instead:
  - **ClueCard**: Shows a description hint + letter count + difficulty stars (the word is hidden)
  - **FoundWordBanner**: Reveals the word dramatically on match (the dopamine moment)
- `word_chip.dart` exists but is **deprecated** — not used in the current design

---

## 7. Known Issues & Gotchas

| Issue | Detail |
|---|---|
| Hardcoded level | Mock data source still returns a fixed 7×7 grid. No dynamic generation yet. |
| Shell tabs | Clues / Stats / Library are routed placeholders, not fully implemented features. |
| Scoring is fake | Results screen uses placeholder score calculations for now. |
| `shouldRepaint` always true | `_WordSearchGridPainter.shouldRepaint()` returns `true` unconditionally. Fine for now but should compare state for optimization later. |
| AI still mocked | Repository/use-case flow is real, but backed by mock data only. |
| FVM required | All flutter commands must use `fvm flutter`, not bare `flutter`. Current Flutter version: **3.41.0**. |
| Tests still growing | Core flow coverage exists now, but more widget and feature tests will be needed as AI/persistence arrive. |

---

## 8. File-by-File Reference

### `lib/main.dart`
- Entry point. Creates `MaterialApp` with `AppTheme.dark` → `BlocProvider<GameCubit>` → `GameScreen`
- Hardcodes a 7×7 grid with 4 `ClueEntity` objects (FLUTTER, DART, CODE, GAME)
- Category: "Software Development"
- **When modifying:** Will become GoRouter app shell. Test data will be replaced by AI generation.

### `lib/core/theme/app_colors.dart`
- 23 static color constants — full "Neon Lexicon" dark palette
- **Status:** ✅ COMPLETE — aligned with DESIGN.md
- **When modifying:** Only add new tokens. Don't change existing hex values without updating DESIGN.md.

### `lib/core/theme/app_text_styles.dart`
- 8 text style getters using `GoogleFonts.spaceGrotesk()` and `GoogleFonts.plusJakartaSans()`
- **Status:** ✅ COMPLETE
- **When modifying:** Add new styles as needed. Keep the dual-font rule: Space Grotesk for game/display, Plus Jakarta Sans for UI/body.

### `lib/core/theme/app_theme.dart`
- Centralized `ThemeData` with dark `ColorScheme`, disabled splashes/highlights/dividers
- **Status:** ✅ COMPLETE
- **When modifying:** Add theme extensions for new widget types. Don't remove NoSplash config.

### `lib/core/theme/app_spacing.dart`
- Spacing scale (4–48px) + rounding scale (4–24px) + asymmetric page margins
- **Status:** ✅ COMPLETE
- **When modifying:** Use these constants everywhere. Don't use magic numbers for padding/margin.

### `lib/features/game/domain/entities/cell_entity.dart`
- Immutable data class: `index`, `letter`, `isSelected`, `isMatched`
- **Status:** ✅ COMPLETE
- **When modifying:** May need `matchedWordId` later for multi-color word highlights.

### `lib/features/game/domain/entities/clue_entity.dart`
- Immutable data class: `word`, `description`, `letterCount`, `difficulty`, `isFound`
- **Status:** ✅ COMPLETE
- **When modifying:** May add `pointValue` for scoring, `category` for filtering.

### `lib/features/game/presentation/cubit/game_state.dart`
- Immutable state: `cells`, `gridSize`, `currentSelection`, `startIndex`, `clues`, `foundWords`, `lastFoundWord`, `category`
- Derived getter: `targetWords` (from `clues.map((c) => c.word)`)
- **Status:** ✅ COMPLETE for current scope
- **When modifying:** Will need `elapsedTime`, `score`, `status` (loading/playing/paused/victory)

### `lib/features/game/presentation/cubit/game_cubit.dart`
- Methods: `initLevel()`, `startSelection()`, `updateSelection()`, `submitSelection()`, `dismissFoundWordBanner()`
- `submitSelection` also updates `ClueEntity.isFound` and sets `lastFoundWord`
- **Status:** ✅ COMPLETE for current scope
- **When modifying:** Add `startTimer()`, `pauseTimer()`, scoring logic, AI integration

### `lib/features/game/presentation/pages/game_screen.dart`
- Full Neon Lexicon layout: app bar, timer pill, category header, grid container, clue cards, found word banner, bottom nav
- Grid wrapped in `surfaceContainerLowest` inset container
- Asymmetric padding: 24px left, 32px right
- **Status:** ✅ COMPLETE for Phase 0
- **When modifying:** Timer will become live. Currency will be dynamic. Bottom nav needs routing.

### `lib/features/game/presentation/widgets/word_search_grid.dart`
- `WordSearchGrid` (StatelessWidget) + `_WordSearchGridPainter` (CustomPainter)
- **Status:** ✅ COMPLETE — high quality, untouched in Phase 0

### `lib/features/game/presentation/widgets/word_search_grid_style.dart`
- Style contract: `getBackgroundColor(index)`, `getTextStyle(index)`, `getRadius(index)`
- **Status:** ✅ COMPLETE

### `lib/features/game/presentation/widgets/clue_card.dart`
- Numbered AI clue card with description, letter count, difficulty stars
- Found state: checkmark badge, strikethrough text, tinted background
- **Status:** ✅ COMPLETE

### `lib/features/game/presentation/widgets/found_word_banner.dart`
- Animated word reveal: slide up → hold 2.5s → fade out → call `onDismiss`
- Green gradient background with teal border and ambient glow
- **Status:** ✅ COMPLETE

### `lib/features/game/presentation/widgets/word_chip.dart`
- **Status:** ⛔ DEPRECATED — not used in Stitch design. Kept for reference.

---

## 9. Dependency Versions

```yaml
# pubspec.yaml (current)
environment:
  sdk: ^3.11.0

dependencies:
  bloc: ^9.2.0
  flutter_bloc: ^9.1.1
  google_fonts: ^6.2.1
  go_router: ^15.1.2

dev_dependencies:
  flutter_lints: ^6.0.0
```

### Planned Dependencies
| Package | Purpose |
|---|---|
| `hive` or `shared_preferences` | Local persistence |
| `equatable` | Value equality for states (optional, currently using manual copyWith) |

---

## 10. Conventions & Rules for AI Agents

> Follow these rules when modifying this codebase:

1. **Read `DESIGN.md` before any visual changes.** It is the design authority.
2. **Read `ROADMAP.md` before any feature work.** It tracks what's done and what's next.
3. **Update this file (`CONTEXT.md`) after any structural changes** (new files, new dependencies, architecture changes).
4. **Update `ROADMAP.md` checkboxes** when completing tasks.
5. **Feature-first folder structure.** New screens go in `features/<feature_name>/presentation/pages/`.
6. **One cubit per feature.** Don't stuff everything into `GameCubit`.
7. **No borders, no drop shadows, no pure black/white.** See DESIGN.md §2, §4, §6.
8. **Use the style injection pattern** for any new grid-like widgets. Don't hardcode colors in widgets.
9. **Immutable state only.** All state classes use `copyWith`. No mutable fields.
10. **Don't break the CustomPainter grid.** It's the most performance-critical widget. Test drag interactions after any grid changes.
11. **Use `fvm flutter` for all commands.** The project uses FVM with Flutter 3.41.0.
12. **Use `AppSpacing` constants.** No magic numbers for padding, margin, or border radius.
13. **No word chips.** The Stitch design uses ClueCard + FoundWordBanner instead.
