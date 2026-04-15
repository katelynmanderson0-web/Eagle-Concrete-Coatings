# Design System Strategy: Industrial Precision

## 1. Overview & Creative North Star
The Creative North Star for this design system is **"The Architectural Monolith."** 

We are moving away from the "template" aesthetic of local service providers and moving toward a high-end, editorial experience that mirrors the permanence and strength of concrete itself. This system treats the digital canvas as a structural blueprint. We utilize intentional asymmetry, heavy typographic weight, and "mass-based" layouts to convey an unshakable sense of reliability. 

Instead of thin lines and airy decorations, we use tonal depth and bold blocks of color to create a sense of industrial craftsmanship. This is not just a website; it is a digital representation of a solid foundation.

---

## 2. Colors & Surface Logic
The palette is rooted in high-contrast authority. We utilize a "Deep-Sea" Navy and a "Safety" Red to evoke industrial standards while maintaining a premium finish.

### The "No-Line" Rule
To achieve a high-end editorial feel, **1px solid borders are strictly prohibited for sectioning.** Boundaries must be defined through background color shifts. For example, a `surface-container-low` section should sit directly against a `surface` background. The eye should perceive the change in "mass" rather than a thin, artificial line.

### Surface Hierarchy & Nesting
Treat the UI as a series of physical layers. Use the surface tiers to create "nested" depth:
- **Base Layer:** `surface` (#f9f9f9) for the primary canvas.
- **In-Set Content:** `surface-container-low` (#f3f3f3) for subtle content grouping.
- **Floating High-Priority:** `surface-container-lowest` (#ffffff) for high-impact cards or callouts.
- **The Monolith:** `primary-container` (#002147) for footer or hero blocks to anchor the page.

### The "Glass & Gradient" Rule
To prevent the navy from feeling "flat," use subtle radial gradients transitioning from `primary` (#000a1e) to `primary-container` (#002147). For floating navigation elements over imagery, use a **Glassmorphism** approach: 
- Background: `surface` at 80% opacity.
- Effect: `backdrop-blur` (12px to 20px).

### Signature Textures
Apply a subtle "Concrete Grit" noise overlay (2-3% opacity) on `surface-variant` elements. This provides a tactile, industrial soul that feels bespoke rather than generic.

---

## 3. Typography
We use **Inter** as our typographic workhorse. Its geometric clarity supports the industrial theme while remaining highly legible.

*   **Display & Headlines:** Use `display-lg` and `headline-lg` with `font-weight: 800` (Extra Bold). This mimics the heavy-duty stamping found on industrial equipment. Headlines should use tight letter-spacing (-0.02em) to feel like a singular, solid block.
*   **Body & Labels:** Use `body-lg` for readability. Labels should be uppercase with slightly increased letter-spacing (+0.05em) to mimic technical schematics or blueprints.
*   **Hierarchy as Authority:** Use extreme scale contrast. A `display-lg` headline should sit near `body-md` text to create an editorial, high-fashion-meets-industrial look.

---

## 4. Elevation & Depth
In this system, depth is achieved through **Tonal Layering**, not structural scaffolding.

*   **The Layering Principle:** Place a `surface-container-lowest` (#ffffff) card on a `surface-container-low` (#f3f3f3) background. The 2% difference in luminosity creates a sophisticated, "soft-touch" lift.
*   **Ambient Shadows:** If a card must "float" (e.g., a lead capture form), use an extra-diffused shadow: `box-shadow: 0 20px 40px rgba(0, 10, 30, 0.06)`. Note the use of a Navy tint (`primary`) in the shadow rather than grey, which keeps the shadows feeling natural and clean.
*   **The "Ghost Border" Fallback:** If a divider is functionally required, use `outline-variant` at 15% opacity. Never use 100% opaque lines.

---

## 5. Components

### Buttons (The "Actuators")
*   **Primary:** `secondary` (#bc0000) background with `on-secondary` (#ffffff) text. Use `md` (0.375rem) roundedness for a "milled" look. The red must feel like a high-visibility safety command.
*   **Secondary:** `primary-container` (#002147) with `on-primary` text. This provides the professional "Navy" contrast requested.
*   **Tertiary:** No background, `primary` text, with a `secondary` 2px underline that only appears on hover.

### Cards & Lists
*   **Forbid Dividers:** Separate list items using `vertical white space` (from the spacing scale) or subtle shifts between `surface-container` and `surface-container-high`.
*   **The "Structural" Card:** Cards should not have borders. Use the "Layering Principle" (White on Grey) to define the container.

### Input Fields
*   **Industrial State:** Use `surface-container-highest` for the input background. On focus, transition the background to `surface-container-lowest` and add a 2px `primary` bottom-border only. This mimics a clipboard or technical form.

### Signature Component: The "Process Meter"
A bespoke progress tracker for project phases (Prep, Grind, Coat, Seal). Use heavy `primary` blocks that "fill" with `secondary` (Red) to indicate progress, using `label-md` for technical annotations.

---

## 6. Do's and Don'ts

### Do:
*   **Use Asymmetry:** Align a large headline to the left and a small body paragraph to the extreme right to create a "Blueprint" layout.
*   **Embrace High Contrast:** Place `Crisp White` text directly over `Navy Blue` blocks for maximum authority.
*   **Use "Mass":** Make CTAs and headers feel heavy and significant.

### Don't:
*   **No "Web 2.0" Shadows:** Avoid small, dark, harsh shadows. They feel cheap and "off-the-shelf."
*   **No Rounded Pills:** Avoid `full` roundedness for buttons. It feels too "tech-startup." Use `md` or `none` to maintain an industrial, masculine edge.
*   **No Thin Lines:** Do not use 1px dividers to separate sections. Trust the background color shifts to do the work.