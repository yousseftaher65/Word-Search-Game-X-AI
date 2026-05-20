# Design System Document

 

## 1. Overview & Creative North Star: "The Neon Lexicon"

 

This design system is built to elevate a mobile word search game into a premium, editorial-grade digital experience. We are moving away from the "toy-like" aesthetics of traditional mobile games in favor of a concept we call **"The Neon Lexicon."**

 

The North Star of this system is the intersection of **Technological Precision** and **Fluid Play**. We achieve this through a "High-End Editorial" lens: using aggressive typographic scales, intentional asymmetry in layout, and a "No-Line" philosophy that relies on tonal depth rather than structural borders. The interface should feel like a living, breathing document—a piece of frosted glass suspended in a digital void where words are the primary heroes.

 

---

 

## 2. Colors & Atmospheric Depth

 

We utilize a Material-based tonal palette to ensure the dark mode—the primary environment for the game screen—remains legible yet immersive.

 

### The "No-Line" Rule

**Explicit Instruction:** Do not use 1px solid borders for sectioning or containment. Boundaries must be defined solely through background color shifts. To separate a game board from the navigation, use a `surface-container-low` section sitting on a `surface` background.

 

### Surface Hierarchy & Nesting

Instead of a flat grid, treat the UI as a series of physical layers.

*   **Base:** `surface` (#0f1417)

*   **Deepest Inset:** `surface-container-lowest` (#0a0f12) — Use for the background of the word grid itself.

*   **Standard Cards:** `surface-container` (#1b2023) — Use for UI panels.

*   **High Priority:** `surface-container-highest` (#313539) — Use for active modals or drawers.

 

### The "Glass & Gradient" Rule

To escape the "flat" look, floating elements (like the current word preview) should use **Glassmorphism**:

*   **Fill:** `surface-variant` (#313539) at 60% opacity.

*   **Effect:** `backdrop-filter: blur(12px)`.

*   **Signature Texture:** Main Action Buttons should not be flat. Apply a subtle linear gradient: `primary` (#44f693) to `primary-container` (#00d97a) at a 135-degree angle to provide a "weighted" feel.

 

---

 

## 3. Typography: The Editorial Edge

 

The contrast between the geometric, tech-leaning **Space Grotesk** and the humanist **Plus Jakarta Sans** creates a sophisticated tension.

 

*   **Display & Headlines (Space Grotesk):** These are your "Statement" layers. Use `display-lg` (3.5rem) for score milestones and `headline-md` (1.75rem) for level titles. The tight tracking and monospaced-influence of Space Grotesk should feel like a high-end fashion magazine header.

*   **Body & Labels (Plus Jakarta Sans):** Designed for maximum readability during intense gameplay. Use `body-md` (0.875rem) for instructions and `label-md` (0.75rem) for metadata.

*   **Hierarchy Note:** Use high-contrast sizing. If a headline is large, make the supporting body text significantly smaller but with generous line-height (1.6) to create "breathing room."

 

---

 

## 4. Elevation & Depth: Tonal Layering

 

Traditional drop shadows are forbidden. We use **Ambient Lighting** and **Tonal Layering** to define space.

 

### The Layering Principle

Achieve depth by "stacking" surface tokens. Place a `surface-container-low` card on a `surface` background. The eye perceives the subtle shift in hex value as a change in physical height.

 

### Ambient Shadows

If an element must "float" (e.g., a "Power-Up" menu), use a "Tinted Ambient Shadow":

*   **Color:** `on-surface` (#dfe3e7) at 4% opacity.

*   **Blur:** 24px.

*   **Spread:** -4px.

*   This mimics natural light reflecting off a dark surface rather than a generic black shadow.

 

### The "Ghost Border" Fallback

If accessibility requires a container edge, use a **Ghost Border**: `outline-variant` (#3c4a3e) at 15% opacity. Never use 100% opaque borders.

 

---

 

## 5. Components

 

### Buttons (The "Tactile" Scale)

*   **Primary:** `primary` gradient, `lg` (1rem) roundedness. 12px vertical padding. Use `on-primary` text in Semi-Bold.

*   **Secondary:** `secondary-container` (#0375b2) background, no border. For "Back" or "Settings" actions.

*   **Tertiary:** Transparent background with `primary` text. For low-priority "Skip" actions.

 

### Chips (The "Data" Pill)

*   **Selection Chips:** `sm` (0.25rem) roundedness. Use `tertiary-container` (#faaf00) for "Active" states to highlight currency or rewards.

*   **Layout:** Use 8px spacing between chips.

 

### Cards & Game Lists

*   **Rules:** Forbid divider lines.

*   **Separation:** Use a `1.5rem` (xl) vertical gap between list items, or shift the background of alternating items from `surface-container` to `surface-container-low`.

*   **Rounding:** Always `lg` (1rem / 16px) for main containers to maintain the "iOS-plus" smoothness.

 

### The "Word-Grid" Tile (Game Specific)

*   **Unselected:** `surface-container-high` (#262b2e) with `md` (0.75rem) rounding.

*   **Selected:** `primary` (#44f693) background with `on-primary` (#00391c) text. Use a 4px inner glow (box-shadow: inset) to make tiles look "pressed."

 

---

 

## 6. Do’s and Don’ts

 

### Do:

*   **Do** use asymmetrical margins. A 24px left margin and 32px right margin can make a level-summary page feel custom and premium.

*   **Do** use "Negative Space as a Component." Treat empty air as a structural element to direct the player's eye to the word grid.

*   **Do** prioritize the `surface-dim` and `surface-container-lowest` tokens for the game board to reduce eye strain during long sessions.

 

### Don’t:

*   **Don’t** use pure black (#000000) or pure white (#FFFFFF). Use the provided `surface` and `on-surface` tokens to maintain the "editorial" softness.

*   **Don’t** use standard iOS blue for links. Use the `secondary` (Steel Blue) or `primary` (Cyan-Teal) to keep the brand identity intact.

*   **Don’t** use 1px dividers. If you feel the need for a divider, increase the white space instead. If that fails, use a 4px tall `surface-container-lowest` block as a "structural gap."