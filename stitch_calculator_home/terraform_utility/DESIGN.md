# Design System Specification: The Digital Agronomist

## 1. Overview & Creative North Star
**Creative North Star: "Precision Earth"**
This design system rejects the "rugged/distressed" clichés of agricultural software. Instead, it adopts an editorial, high-precision aesthetic that treats farm data with the same prestige as a luxury timepiece or a high-end architectural firm. We achieve this through **Organic Brutalism**: combining the rigid, functional clarity of a data-heavy utility with the soft, asymmetrical soul of the natural world.

The layout should never feel like a static grid of boxes. We use intentional white space (the "Breathing Room" principle) and overlapping layers to create a sense of topographical depth. This isn't just a tool; it’s a sophisticated command center for the modern land steward.

---

## 2. Colors & Tonal Architecture
The palette is rooted in the soil but polished for the screen. We move away from high-contrast black/white to a more sophisticated "Atmospheric" spectrum.

### The "No-Line" Rule
**Borders are strictly prohibited for sectioning.** To separate a sidebar from a main feed, or a header from a body, use a background shift from `surface` (#faf9f7) to `surface-container-low` (#f4f3f1). Traditional 1px lines create visual noise; tonal shifts create "zones" of focus.

### Surface Hierarchy & Nesting
Treat the UI as a physical stack of materials.
*   **Base Layer:** `surface` (#faf9f7)
*   **Sub-Section:** `surface-container-low` (#f4f3f1)
*   **Interactive Cards:** `surface-container-lowest` (#ffffff)
*   **High-Priority Overlays:** `surface-container-high` (#e9e8e6)

### The "Glass & Gradient" Rule
To elevate the app from "utility" to "premium," floating action buttons or high-level navigation bars should utilize **Glassmorphism**. Use `surface` at 80% opacity with a `20px` backdrop blur. 
*   **Signature Texture:** For primary CTAs, apply a subtle linear gradient from `primary` (#173809) to `primary_container` (#2d4f1e) at a 135-degree angle. This adds a "weighted" feel that a flat hex code cannot replicate.

---

## 3. Typography: The Editorial Scale
We pair **Manrope** (Display/Headline) for a modern, geometric authority with **Public Sans** (Body/Labels) for its neutral, highly legible characteristics in high-glare outdoor environments.

*   **Display (Manrope):** Large, bold, and authoritative. Use `display-lg` (3.5rem) for hero data points (e.g., total acreage or current yield).
*   **Headline (Manrope):** `headline-md` (1.75rem) should be used for section titles, treated with tight letter-spacing (-0.02em) to feel "tight" and professional.
*   **Body (Public Sans):** `body-lg` (1rem) is the workhorse. Ensure a line-height of 1.6 for maximum readability while moving through a field.
*   **The Identity Shift:** Always use `label-md` (0.75rem) in All Caps with +0.05em tracking for metadata. This provides an "archival" look that suggests reliability and precision.

---

## 4. Elevation & Depth
We abandon the "drop shadow" of 2014. Elevation in this system is achieved through **Tonal Layering** and **Ambient Light**.

*   **The Layering Principle:** Place a `surface-container-lowest` card on a `surface-container-low` background. This creates a "soft lift" that feels architectural.
*   **Ambient Shadows:** If a card must float (e.g., a critical alert), use a shadow tinted with `on-surface` (#1a1c1b) at 6% opacity, with a `32px` blur and `8px` Y-offset. It should feel like a cloud’s shadow on a field, not a black glow.
*   **The Ghost Border:** If a boundary is required for accessibility in input fields, use `outline-variant` (#c3c8bb) at **20% opacity**. It should be felt, not seen.

---

## 5. Components

### Input Fields (The Data Entry Standard)
*   **Structure:** Use `surface-container-lowest` (#ffffff) for the field background to make it "pop" against `surface` pages.
*   **Corners:** Apply `md` (0.75rem) roundedness.
*   **Label:** Always persistent `label-md` above the field. Never use floating placeholders that disappear; farmers need constant context.

### Buttons (The Tactile Action)
*   **Primary:** Gradient of `primary` to `primary_container`. White text. Roundedness `full` (9999px) for high touch-target confidence.
*   **Secondary:** `secondary_fixed` (#ffdbce) background with `on_secondary_fixed` (#2c160c) text. This provides a warm, "clay-toned" contrast to the deep greens.

### Cards & Lists (The Narrative Feed)
*   **Constraint:** **Forbid divider lines.** 
*   **Execution:** Use a `16` (4rem) vertical spacing unit between list items, or place each item on a `surface-container-low` pill-shape to separate it from the background.
*   **Asymmetry:** In dashboard views, vary the width of cards (e.g., a 60/40 split) to avoid a "boring" 50/50 grid.

### Specialty Component: The "Soil Status" Chip
*   A custom chip variant using `tertiary_fixed` (#c6eeb1). It uses a small 4px "live" pulse indicator in the leading edge to show real-time sensor connectivity.

---

## 6. Do’s and Don’ts

### Do:
*   **Do** use `primary_fixed` (#c5efad) as a highlight color for "Success" or "Optimal" states instead of a generic bright green.
*   **Do** lean into the `xl` (1.5rem) roundedness for large containers to mimic the softness of organic shapes.
*   **Do** use `20` (5rem) spacing for major section breaks to let the data "breathe."

### Don't:
*   **Don’t** use pure black (#000000) for text. Use `on_surface` (#1a1c1b) to maintain the soft, premium earthy tone.
*   **Don’t** use 1px borders to separate content. If you think you need a line, use a 4px gap of `surface-container-high` instead.
*   **Don’t** use "Alert Red" for everything. Use the `error` (#ba1a1a) sparingly; for non-critical warnings, use the `secondary` clay tones to avoid "alarm fatigue" in the field.