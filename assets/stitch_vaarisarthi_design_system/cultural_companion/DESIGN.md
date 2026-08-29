---
name: Cultural Companion
colors:
  surface: '#fff9ef'
  surface-dim: '#dfd9d1'
  surface-bright: '#fff9ef'
  surface-container-lowest: '#ffffff'
  surface-container-low: '#f9f3ea'
  surface-container: '#f3ede4'
  surface-container-high: '#ede7de'
  surface-container-highest: '#e7e2d9'
  on-surface: '#1d1b16'
  on-surface-variant: '#554338'
  inverse-surface: '#32302a'
  inverse-on-surface: '#f6f0e7'
  outline: '#887366'
  outline-variant: '#dcc1b3'
  surface-tint: '#984700'
  primary: '#954500'
  on-primary: '#ffffff'
  primary-container: '#b65b14'
  on-primary-container: '#fffbff'
  inverse-primary: '#ffb68a'
  secondary: '#2a6a48'
  on-secondary: '#ffffff'
  secondary-container: '#acefc3'
  on-secondary-container: '#2f6e4c'
  tertiary: '#006481'
  on-tertiary: '#ffffff'
  tertiary-container: '#007ea2'
  on-tertiary-container: '#fbfdff'
  error: '#ba1a1a'
  on-error: '#ffffff'
  error-container: '#ffdad6'
  on-error-container: '#93000a'
  primary-fixed: '#ffdbc8'
  primary-fixed-dim: '#ffb68a'
  on-primary-fixed: '#321300'
  on-primary-fixed-variant: '#743500'
  secondary-fixed: '#aef1c6'
  secondary-fixed-dim: '#93d5ab'
  on-secondary-fixed: '#002111'
  on-secondary-fixed-variant: '#0a5132'
  tertiary-fixed: '#bee9ff'
  tertiary-fixed-dim: '#69d3ff'
  on-tertiary-fixed: '#001f2a'
  on-tertiary-fixed-variant: '#004d64'
  background: '#fff9ef'
  on-background: '#1d1b16'
  surface-variant: '#e7e2d9'
  emergency-red: '#BA1A1A'
  alert-gold: '#785600'
  surface-white: '#FFFFFF'
typography:
  headline-lg:
    fontFamily: Inter
    fontSize: 32px
    fontWeight: '700'
    lineHeight: 40px
  headline-md:
    fontFamily: Inter
    fontSize: 24px
    fontWeight: '600'
    lineHeight: 32px
  headline-sm:
    fontFamily: Inter
    fontSize: 20px
    fontWeight: '600'
    lineHeight: 28px
  body-lg:
    fontFamily: Inter
    fontSize: 18px
    fontWeight: '400'
    lineHeight: 28px
  body-md:
    fontFamily: Inter
    fontSize: 16px
    fontWeight: '400'
    lineHeight: 24px
  body-sm:
    fontFamily: Inter
    fontSize: 14px
    fontWeight: '400'
    lineHeight: 20px
  label-lg:
    fontFamily: Inter
    fontSize: 14px
    fontWeight: '500'
    lineHeight: 20px
    letterSpacing: 0.1px
  label-sm:
    fontFamily: Inter
    fontSize: 12px
    fontWeight: '500'
    lineHeight: 16px
  headline-lg-mobile:
    fontFamily: Inter
    fontSize: 28px
    fontWeight: '700'
    lineHeight: 36px
  devanagari-headline:
    fontFamily: Noto Serif Devanagari
    fontSize: 22px
    fontWeight: '700'
    lineHeight: 36px
  devanagari-body:
    fontFamily: Noto Serif Devanagari
    fontSize: 18px
    fontWeight: '400'
    lineHeight: 30px
rounded:
  sm: 0.25rem
  DEFAULT: 0.5rem
  md: 0.75rem
  lg: 1rem
  xl: 1.5rem
  full: 9999px
spacing:
  base: 8px
  margin-mobile: 20px
  margin-desktop: 40px
  gutter: 16px
  section-gap: 32px
  touch-target-min: 48px
---

## Brand & Style
The design system is rooted in the concept of "Digital Pilgrimage Heritage," designed to support the Warkari journey with cultural sensitivity and modern utility. The brand personality is warm, protective, and reliable—acting as a digital companion for pilgrims. 

The visual style is a blend of **Minimalism** and **Tactile Modernism**. It uses heavy whitespace and a refined color palette to ensure clarity in bright outdoor environments, while employing soft, physical metaphors in its UI components to feel approachable for a multi-generational audience. The updated logo, a magnifying glass within a pin icon, symbolizes the core mission: guidance and discovery within the spiritual journey.

## Colors
The color palette draws from the natural and spiritual landscape of Maharashtra.
- **Primary (Terracotta):** This is the core brand color, used for primary actions, critical navigation states, and the logo mark. It reflects the traditional saffron and earth tones of the pilgrimage.
- **Neutral (Cream):** A warm, off-white base used for the main background. This reduces visual fatigue and eye strain during high-glare, outdoor usage.
- **Secondary (Forest Green):** Reserved for "Safe" indicators, successful check-ins, and dindi (group) location statuses.
- **Functional Accents:** Emergency Red is strictly reserved for SOS features, while Alert Gold is used for informational warnings that require attention.

## Typography
The typography system implements a dual-script hierarchy to ensure absolute clarity for all users. 

**English Support:**
- **Headings:** Utilizes a clean, high-impact sans-serif in Bold/Semibold weights.
- **Body:** Uses a clear, high-legibility sans-serif for functional UI text and descriptions.

**Marathi (Devanagari) Support:**
- **Script:** Employs **Noto Serif Devanagari** for all Marathi text.
- **Line Height:** Marathi requires a minimum of 1.5x line-height to prevent the clipping of vowel markers (matras). 
- **Visual Weight:** Because the serif Devanagari font appears lighter than the bold sans-serif, always use the Bold weight for Marathi headings to maintain perceived visual balance with English counterparts.

## Layout & Spacing
This design system uses a **Fluid Grid** model optimized for high-mobility use cases.
- **Mobile First:** The layout centers on a single-column flow with a 20px side margin. Cards and containers should span the width of the viewport minus these margins.
- **Rhythm:** A base-8 spacing scale is applied. Use 16px for internal card padding and 32px to separate distinct content sections.
- **Safe Areas:** A 100px bottom safe-zone must be maintained to accommodate the floating pill navigation bar and the prominent SOS action.
- **Touch Targets:** All interactive elements must adhere to a minimum 48x48px footprint to ensure accessibility for elderly users and users on the move.

## Elevation & Depth
Hierarchy is established through **Tonal Layering** and **Ambient Shadows**.
- **The Base:** The Cream background (#F5EFE6) is the foundation.
- **Surface Layer:** White cards are elevated using a soft, ultra-diffused shadow (`0px 4px 20px rgba(26, 26, 26, 0.08)`) to suggest they are "floating" and easily interactable.
- **High Elevation:** Interactive elements like the Bottom Nav and Floating Action Buttons (FABs) use a slightly more defined shadow to indicate they are the highest priority layer.
- **SOS Element:** Employs a subtle inner glow or gradient to create a sense of physical depth, making it look like a physical button that can be "pressed" in an emergency.

## Shapes
The shape language is **Rounded**, avoiding sharp edges to reinforce a feeling of safety and friendliness.
- **Cards:** Use a 1rem (16px) radius for standard containers and a 1.5rem (24px) radius for major feature cards.
- **Interactive:** Buttons and the navigation bar are strictly pill-shaped (fully rounded).
- **Avatars:** Always rendered as circles.
- **Iconography:** Icons should be housed in circles or heavily rounded squares (0.5rem radius) to maintain consistency with the brand's soft visual profile.

## Components
- **Floating Bottom Nav:** A pill-shaped white container with a background blur backdrop. Icons use the Primary Terracotta for active states.
- **SOS Button:** A persistent, high-contrast button in Emergency Red. It must be accessible from any screen within one tap, featuring a tactile "pressable" appearance.
- **Action Cards:** White containers with 24px corner radius. Content should use a consistent 16px internal padding.
- **Language Toggle:** A rounded chip-style toggle in the top-right of the header, clearly displaying "EN | मराठी" with the selected language highlighted in Terracotta.
- **Input Fields:** Use a slightly darker cream (#EDE3CE) for the field background with a 16px corner radius, moving away from "box" aesthetics to something more organic and pill-like.
- **Voice Search FAB:** A circular button located in the primary action zone, suggesting accessibility for users who prefer verbal navigation.