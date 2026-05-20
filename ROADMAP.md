# WordQuest AI — Development Roadmap

> **Last Updated:** 2026-04-15 (v2 — corrected from Stitch review)
> **Design Source:** Google Stitch – 4-screen mobile flow (Home, Loading, Game, Victory)
> **Design System:** "The Neon Lexicon" (see `DESIGN.md`)

---

## Legend

- ✅ Done
- 🔨 In Progress
- ⬜ Not Started

---

## Phase 0 — Foundation (Theme & Architecture)

> Align the codebase with DESIGN.md and establish shared infrastructure.

- ✅ Project scaffolding (Flutter + BLoC/Cubit)
- ✅ Feature-based folder structure (`features/game/`)
- ✅ Domain entity: `CellEntity`
- ✅ **Create `ClueEntity`** → domain model for AI clues (word, description, letterCount, difficulty, isFound)
- ✅ `GameCubit` + `GameState` (selection, matching, submission)
- ✅ `WordSearchGrid` via `CustomPainter` (high-performance rendering)
- ✅ `WordSearchGridStyle` injection (OCP-compliant)
- ✅ **Rewrite `app_colors.dart`** → dark-mode "Neon Lexicon" palette
- ✅ **Update `app_text_styles.dart`** → fix sizes, add `bodyMd`, `labelSm`
- ✅ **Add Google Fonts** (`google_fonts` package or bundled assets for Space Grotesk + Plus Jakarta Sans)
- ✅ **Create `app_theme.dart`** → centralized `ThemeData` with dark `ColorScheme`
- ✅ **Create `app_spacing.dart`** → spacing constants (4, 8, 12, 16, 24, 32, 48)

---

## Phase 1 — Home Screen: "What's your Quest?"

> **Stitch Screen:** "Home - Topic Entry"

### 1.1 Layout & Structure
- ✅ Create `features/home/presentation/pages/home_screen.dart`
- ✅ App bar row: "WordQuest AI" logo/text (left) + gem currency display (right)
- ✅ Hero headline: "What's your Quest?" (`displayLg` / Space Grotesk)
- ✅ Subtitle: body text in Plus Jakarta Sans
- ✅ Asymmetric padding (24px left, 32px right per DESIGN.md)

### 1.2 Topic Input
- ✅ Create `features/home/presentation/widgets/topic_input_field.dart`
- ✅ Custom text field with placeholder: "e.g., Cosmic Exploration or 80s..."
- ✅ Dark surface background, no hard borders (tonal shift only)
- ✅ Focus state with `primary` accent glow

### 1.3 Trending Topics
- ✅ Create `features/home/presentation/widgets/trending_topic_chip.dart`
- ✅ Chip grid/wrap with 8px spacing
- ✅ Default state: `surfaceContainerHigh` background
- 🔨 Selected state: tonal primary emphasis applied without explicit border to respect design rules
- ✅ Categories: configurable list (Ancient Civilizations, Cyberpunk Cities, etc.)

### 1.4 Generate Puzzle CTA
- ✅ Create `core/widgets/gradient_button.dart`
- ⬜ Primary gradient: `#44f693` → `#00d97a` at 135°
- ⬜ Full-width, `lg` rounding (16px), semi-bold text
- ⬜ Energy cost subtitle: "Consumes 10 Energy Units • Refills in 14m"

### 1.5 Bottom Navigation Bar
- ✅ Create `core/widgets/app_bottom_nav.dart`
- ⬜ 4 tabs: Play, Clues, Stats, Library
- ⬜ Active tab: `primary` color icon/label
- ⬜ Inactive: `onSurface` dimmed
- ⬜ Dark surface background, no top border (tonal shift)

---

## Phase 2 — AI Generation Loading Screen

> **Stitch Screen:** "AI Generation Loading"

### 2.1 Layout
- ✅ Create `features/loading/presentation/pages/loading_screen.dart`
- ⬜ Header: "WordQuest AI" / "NEURAL ENGINE ONLINE" subtitle

### 2.2 Animated Letter Grid
- ✅ Create `features/loading/presentation/widgets/animated_letter_matrix.dart`
- ⬜ Background grid of random letters (dimmed)
- ⬜ Subset of letters highlight in `primary` green with scale/glow animation
- ⬜ Letters fade in/out in a staggered pattern

### 2.3 Loading Status
- ⬜ "Building your puzzle..." text with topic chip below (e.g., "Deep Sea Mysteries")
- ⬜ Animated progress indicator (custom, not Material default)
- ⬜ "Finding hidden words in the cosmos..." animated text
- ⬜ Stats footer: "NEURAL CROSS-REFERENCING", "8,492 words analyzed..."
- ⬜ Session ID and Algorithm metadata (bottom)

---

## Phase 3 — Main Game Screen (Improved Layout)

> **Stitch Screen:** "Main Game (Improved Layout)"
> **Current state:** Basic grid exists. Needs major visual + feature upgrade.
> **Key insight:** The Stitch design does NOT use word chips. It uses AI-generated clue cards
> (descriptions without revealing the word) and a found-word reveal banner.

### 3.1 App Bar & Game Header
- ⬜ App bar row: "WordQuest AI" branding (left) + gem currency "1,250 🔥" (right)
- ⬜ Centered timer pill: green dot + "04:12" on `surfaceContainerHigh` background
- ✅ Timer display (now driven by elapsed time in cubit state)
- ✅ Implement `TimerCubit` or add timer to `GameState`
- ⬜ "CURRENT CATEGORY" label (`labelMd`, `primary` green, uppercase)
- ⬜ Category name headline (`headlineMd`, `onSurface`): "Cyberpunk Literature"

### 3.2 Word Grid Overhaul
- ✅ Grid rendering via CustomPainter
- ✅ Drag selection logic (start → update → submit)
- ✅ **Fix tile tokens** — unselected: `surfaceContainerHigh` (#262b2e), selected: `primary` (#44f693)
- 🔨 **Add inset glow** on selected tiles (4px inner shadow via CustomPainter)
- ✅ **Matched word highlight** — green letters stay lit on the grid after found
- ✅ **Grid background container** — `surfaceContainerLowest` (#0a0f12) behind the grid

### 3.3 AI Generated Clues Section (replaces word chips)
- ✅ Create `features/game/presentation/widgets/clue_card.dart`
- ⬜ Section header: "⚡ AI Generated Clues" with lightbulb/bolt icon
- ⬜ Numbered clue list ("01", "02", ...)
- ⬜ Each clue card layout:
  - Left: zero-padded number badge
  - Center: description text (`bodyMd`, line-height 1.6) — does NOT reveal the word
  - Right: letter count ("11 LETTERS") + difficulty stars (1–3, gold filled / gray empty)
- ⬜ Card background: `surfaceContainer` (#1b2023), `lg` (16px) rounding, no borders
- ⬜ Found state: checkmark icon overlay + dimmed/strikethrough styling
- ⬜ Scrollable list below the grid
- ✅ **Deprecate `word_chip.dart`** — not used in the Stitch design

### 3.4 Found Word Banner (the "dopamine moment")
- ✅ Create `features/game/presentation/widgets/found_word_banner.dart`
- ⬜ Full-width banner that reveals the found word in large text
- ⬜ Layout: word name (`headlineMd`, Space Grotesk) + letter count badge
- ⬜ Background: `primary` (#44f693) or glassmorphic gradient
- ⬜ Dashed teal/cyan border outline (visible in Stitch)
- ⬜ Animation: slide up from below grid → hold ~2s → fade/slide out
- ✅ Triggered by `GameCubit.submitSelection()` when `isMatch == true`
- ✅ Wire `lastFoundWord` in `GameState` to drive the banner

---

## Phase 4 — Victory / Results Screen

> **Stitch Screen:** "Victory Results"

### 4.1 Layout
- ✅ Create `features/results/presentation/pages/results_screen.dart`
- ⬜ Green border glow effect (victory vibe)
- ⬜ "VICTORY ACHIEVEMENT" badge + "RANK UP Level 24"

### 4.2 Score Display
- ⬜ Large score number: "14,850" (`displayLg`, Space Grotesk, `primary` green)
- ⬜ "TOTAL POINTS EARNED" subtitle

### 4.3 Stats Row
- ✅ Create `features/results/presentation/widgets/stat_card.dart`
- ⬜ Three stat cards in a row: Time Spent, Words Found, Accuracy
- ⬜ Each: icon + value + label
- ⬜ Tonal card background (`surfaceContainer`)

### 4.4 Best Words List
- ⬜ "Best Words" header + "View Full List" link
- ⬜ Word chips with point values (e.g., "CYBERNETICS +150")
- ⬜ `tertiaryContainer` accent for high-value words

### 4.5 Suggested Next Quests
- ⬜ "SUGGESTED NEXT QUESTS" section
- ⬜ Topic suggestion chips (# Quantum Physics, # Renaissance Art, etc.)

### 4.6 Action Buttons
- ⬜ "Play Again" → primary gradient button
- ⬜ "Share Achievements" → secondary button (`secondaryContainer`)

---

## Phase 5 — State Management & Business Logic

> Connect the AI, scoring, and progression systems.

### 5.1 AI Integration
- ⬜ Define `PuzzleGeneratorService` interface
- ⬜ Implement AI-powered puzzle generation (topic → grid + words + clues)
- ⬜ Add loading/error states to cubit

### 5.2 Scoring System
- ⬜ Create `domain/entities/score_entity.dart`
- ⬜ Points per word (based on length, rarity, difficulty)
- ⬜ Accuracy calculation
- ⬜ Time bonus

### 5.3 Energy / Currency System
- ⬜ Create `features/economy/` feature module
- ⬜ Energy units (refill timer)
- ⬜ Gem currency display
- ⬜ Persist with local storage

### 5.4 Timer
- ✅ Add elapsed time tracking to `GameCubit`
- ✅ Display formatted time (MM:SS) in game header

---

## Phase 6 — Navigation & App Shell

- ✅ Set up `GoRouter` or `Navigator 2.0` routing
- ✅ Route: `/` → Home
- ✅ Route: `/loading` → AI Generation
- ✅ Route: `/app/play` → Main Game
- ✅ Route: `/results` → Victory
- ✅ Bottom nav state management (Play, Clues, Stats, Library)
- ✅ Clues screen (placeholder)
- ✅ Stats screen (placeholder)
- ✅ Library screen (placeholder)

---

## Phase 7 — Polish & Animation

- ⬜ Tile selection micro-animation (scale + glow pulse)
- ⬜ Word match celebration animation (confetti / particle burst)
- ⬜ Screen transitions (shared element for grid?)
- ⬜ Loading screen letter stagger animation
- ⬜ Victory screen score count-up animation
- ⬜ Haptic feedback on selection and match
- ⬜ Sound effects (optional)

---

## Phase 8 — Persistence & Platform

- ⬜ Local storage for game progress (Hive or SharedPreferences)
- ⬜ Save/resume game state
- ⬜ Leaderboard data structure
- ⬜ Platform-specific adjustments (iOS safe areas, Android back button)
- ⬜ Web build support (if targeting Flutter Web)

---

## Architecture Decision Log

| Decision | Choice | Rationale |
|---|---|---|
| State Management | BLoC / Cubit | Already in place, scalable, testable |
| Grid Rendering | CustomPainter | Best performance for frequent repaints during drag |
| Style Injection | `WordSearchGridStyle` | OCP-compliant, decouples tokens from widget |
| Folder Structure | Feature-first | Each screen is a self-contained module |
| Design System | "The Neon Lexicon" | Dark-first, editorial, glassmorphic — defined in `DESIGN.md` |
| Typography | Space Grotesk + Plus Jakarta Sans | Geometric precision (game) + Humanist readability (UI) |
| Word list UX | Clue cards (not word chips) | Players solve from descriptions, not bare words — more engaging puzzle mechanic |
| Match feedback | Found Word Banner | Dramatic reveal moment instead of a quiet chip color change |
