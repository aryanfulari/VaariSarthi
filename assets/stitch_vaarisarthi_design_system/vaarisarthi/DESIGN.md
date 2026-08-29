---
name: VaariSarthi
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
  secondary-container: '#aceec4'
  on-secondary-container: '#2f6e4c'
  tertiary: '#785600'
  on-tertiary: '#ffffff'
  tertiary-container: '#986d00'
  on-tertiary-container: '#fffbff'
  error: '#ba1a1a'
  on-error: '#ffffff'
  error-container: '#ffdad6'
  on-error-container: '#93000a'
  primary-fixed: '#ffdbc8'
  primary-fixed-dim: '#ffb68a'
  on-primary-fixed: '#321300'
  on-primary-fixed-variant: '#743500'
  secondary-fixed: '#aff1c6'
  secondary-fixed-dim: '#93d5ac'
  on-secondary-fixed: '#002111'
  on-secondary-fixed-variant: '#0a5132'
  tertiary-fixed: '#ffdea6'
  tertiary-fixed-dim: '#f7bd48'
  on-tertiary-fixed: '#271900'
  on-tertiary-fixed-variant: '#5d4200'
  background: '#fff9ef'
  on-background: '#1d1b16'
  surface-variant: '#e7e2d9'
typography:
  headline-lg:
    fontFamily: Quicksand
    fontSize: 32px
    fontWeight: '700'
    lineHeight: 40px
  headline-md:
    fontFamily: Quicksand
    fontSize: 24px
    fontWeight: '700'
    lineHeight: 32px
  headline-sm:
    fontFamily: Quicksand
    fontSize: 20px
    fontWeight: '600'
    lineHeight: 28px
  body-lg:
    fontFamily: Be Vietnam Pro
    fontSize: 18px
    fontWeight: '400'
    lineHeight: 28px
  body-md:
    fontFamily: Be Vietnam Pro
    fontSize: 16px
    fontWeight: '400'
    lineHeight: 24px
  label-lg:
    fontFamily: Be Vietnam Pro
    fontSize: 14px
    fontWeight: '600'
    lineHeight: 20px
    letterSpacing: 0.1px
  label-sm:
    fontFamily: Be Vietnam Pro
    fontSize: 12px
    fontWeight: '500'
    lineHeight: 16px
  headline-lg-mobile:
    fontFamily: Quicksand
    fontSize: 28px
    fontWeight: '700'
    lineHeight: 36px
rounded:
  sm: 0.5rem
  DEFAULT: 1rem
  md: 1.5rem
  lg: 2rem
  xl: 3rem
  full: 9999px
spacing:
  base: 8px
  container-padding: 20px
  element-gap: 16px
  section-margin: 32px
  gutter: 16px
---

## Brand & Style
The design system is built on a foundation of **Cultural Warmth and Approachability**, specifically tailored for the Warkari pilgrimage (Vaari). It avoids corporate coldness in favor of a **Soft-Tactile** aesthetic that feels like a trusted companion. 

The style utilizes a mix of **Minimalism** for clarity and **Tactile** elements to ensure the interface feels grounded and organic. Large radius components and soft shadows create a sense of safety and physical presence, mimicking the comforting nature of traditional hospitality. The interface prioritizes high legibility and ease of use for a multi-generational audience moving in outdoor, high-energy environments.

## Colors
The palette is inspired by the earthy tones of the Maharashtrian landscape and traditional Warkari attire.
- **Primary (Terracotta):** Used for active states, primary actions, and iconography. It represents the "Kesari" spirit of the pilgrimage.
- **Safe Status (Forest Green):** Reserved for "All Clear" signals, successful check-ins, and safe dindi locations.
- **Warning (Amber/Gold):** Paired with a warm tan container for alerts that require attention but not panic.
- **Emergency (Maroon-Red):** High-contrast color dedicated exclusively to the SOS function.
- **Background (Cream):** A soft, non-white base that reduces glare during outdoor use under the sun.

## Typography
The typography system uses **Quicksand** for headings to maintain a friendly, rounded appearance that feels welcoming. For body and UI text, **Be Vietnam Pro** is selected for its contemporary clarity and excellent readability at smaller sizes. 

**Dual-Language Support:** All typography levels must support Devanagari script. Ensure line-heights are generous (1.5x minimum) to prevent clipping of Marathi vowel markers (matras). Headings in Marathi should use the Bold weight to maintain the visual hierarchy established by the English Quicksand counterpart.

## Layout & Spacing
This design system employs a **Fluid Layout** with a focus on generous touch targets for pilgrims on the move.
- **Margins:** A standard 20px horizontal margin is applied to the main viewport.
- **Vertical Rhythm:** A base 8px grid governs all spacing. Use 16px for related items and 32px for separating distinct content blocks.
- **Mobile First:** Content should occupy a single column flow. Cards should span the full width minus the 20px margins.
- **Safe Areas:** Ensure bottom content is padded at least 100px from the bottom to accommodate the floating pill-shaped navigation bar without overlap.

## Elevation & Depth
Hierarchy is established using **Tonal Layering** and **Ambient Shadows**. 
- **The Base:** The Cream (#F5EFE6) background acts as the lowest layer.
- **Surface Cards:** White cards (#FFFFFF) are "floated" using a very soft, diffused shadow: `0px 4px 20px rgba(26, 26, 26, 0.08)`. This creates a tactile, reachable feel.
- **Interactive Elements:** Floating Action Buttons (FABs) and the Nav Bar use a slightly more pronounced shadow to indicate higher elevation and tappability. 
- **SOS Button:** Uses a subtle inner glow or depth to make it appear physically pressable, distinguishing it from standard flat icons.

## Shapes
The shape language is dominated by **Hyper-Rounded** corners to reinforce the "friendly and safe" brand narrative. 
- **Primary Cards:** 24px corner radius.
- **Buttons and Nav Bar:** Pill-shaped (fully rounded).
- **Icons:** Enclosed in circles or rounded squares with at least an 8px radius.
- **Profile Avatar:** Always a perfect circle.
Avoid sharp corners entirely to maintain a soft, non-intimidating visual environment.

## Components
- **Floating Bottom Nav:** A pill-shaped container with a blur backdrop or solid white. Icons should be Terracotta when active. The SOS icon in the center should be Maroon-Red and slightly larger.
- **Action Cards:** Use 24px radius White cards. Content within cards should follow the 16px internal padding rule.
- **SOS Button:** A persistent, floating Maroon-Red button or a highly prominent card. It must be accessible within one tap.
- **Voice Search FAB:** Circular, located above the bottom-right nav area. Use a subtle pulse animation to suggest it is listening/active.
- **Language Toggle:** A small, rounded chip-style button in the top right, displaying "EN | मराठी" with the active language highlighted in Terracotta.
- **Input Fields:** Soft cream background (#EDE3CE) with a 16px radius, moving away from the standard industrial "box" look to a more organic "pill" or "rounded rectangle."