---
name: VaariSarthi - Final App UI
colors:
  background: '#F5EFE6'
  surface: '#FFFFFF'
  primary: '#D9762F'
  success: '#3B7A57'
  warning: '#B8860B'
  warningBg: '#EDE3CE'
  emergency: '#8B3A3A'
  textPrimary: '#1A1A1A'
  textSecondary: '#8A8A8A'
  accentLabel: '#A6462E'
  surface-dim: '#e9d6cd'
  surface-bright: '#fff8f5'
  surface-container-lowest: '#ffffff'
  surface-container-low: '#fff1ea'
  surface-container: '#fdeae1'
  surface-container-high: '#f7e5db'
  surface-container-highest: '#f1dfd6'
  on-surface: '#231a14'
  on-surface-variant: '#554338'
  inverse-surface: '#392e28'
  inverse-on-surface: '#ffede5'
  outline: '#887366'
  outline-variant: '#dcc1b3'
  surface-tint: '#984700'
  on-primary: '#ffffff'
  primary-container: '#b65b14'
  on-primary-container: '#fffbff'
  inverse-primary: '#ffb68a'
  secondary: '#2a6a48'
  on-secondary: '#ffffff'
  secondary-container: '#aceec4'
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
  secondary-fixed: '#aff1c6'
  secondary-fixed-dim: '#93d5ac'
  on-secondary-fixed: '#002111'
  on-secondary-fixed-variant: '#0a5132'
  tertiary-fixed: '#bee9ff'
  tertiary-fixed-dim: '#69d3ff'
  on-tertiary-fixed: '#001f2a'
  on-tertiary-fixed-variant: '#004d64'
  on-background: '#231a14'
  surface-variant: '#f1dfd6'
  warning-bg: '#EDE3CE'
  text-primary: '#1A1A1A'
  text-secondary: '#8A8A8A'
  accent-label: '#A6462E'
typography:
  headings:
    font: Nunito
    weight: bold
    size: 28px
  body:
    font: Nunito
    weight: medium
  devanagari:
    font: Noto Sans Devanagari
  headline-lg:
    fontFamily: Nunito Sans
    fontSize: 28px
    fontWeight: '700'
    lineHeight: 36px
  headline-md:
    fontFamily: Nunito Sans
    fontSize: 22px
    fontWeight: '700'
    lineHeight: 28px
  body-lg:
    fontFamily: Nunito Sans
    fontSize: 18px
    fontWeight: '500'
    lineHeight: 26px
  body-md:
    fontFamily: Nunito Sans
    fontSize: 16px
    fontWeight: '400'
    lineHeight: 24px
  label-md:
    fontFamily: Nunito Sans
    fontSize: 14px
    fontWeight: '500'
    lineHeight: 20px
    letterSpacing: 0.1px
  meta-sm:
    fontFamily: Nunito Sans
    fontSize: 12px
    fontWeight: '400'
    lineHeight: 16px
  devanagari-inline:
    fontFamily: Noto Sans Devanagari
    fontSize: 1em
    fontWeight: '400'
    lineHeight: '1.2'
roundness: 24
spacing: 16
rounded:
  sm: 0.25rem
  DEFAULT: 0.5rem
  md: 0.75rem
  lg: 1rem
  xl: 1.5rem
  full: 9999px
---

# VaariSarthi Design System (App UI)

## 1. Colour Tokens
- **background**: `#F5EFE6` (Warm off-white/cream)
- **surface**: `#FFFFFF` (Card backgrounds, soft shadow, 24px radius)
- **primary**: `#D9762F` (Burnt orange/terracotta — icons, active states)
- **success**: `#3B7A57` (Forest green — "within zone" status)
- **warning**: `#B8860B` (Amber/gold — "outside zone" status)
- **warningBg**: `#EDE3CE` (Warm tan — warning card background)
- **emergency**: `#8B3A3A` (Deep maroon-red — SOS/Emergency only)
- **textPrimary**: `#1A1A1A` (Body text)
- **textSecondary**: `#8A8A8A` (Meta text, secondary labels)
- **accentLabel**: `#A6462E` (Rust red — date/status labels)

## 2. Typography
- **Headings**: Nunito, Bold, Rounded.
- **Body/Labels**: Nunito, Medium for labels, Regular for meta.
- **Devanagari**: Noto Sans Devanagari. Renders inline alongside English for names.

## 3. Persistent Elements
- **App Logo**: Small icon, top-left.
- **Language Toggle**: Globe icon, top-right (EN | मराठी).
- **Voice Search**: Floating mic button, bottom-right (above nav).
- **Bottom Nav**: 5-tab pill: Home, Map, SOS, Dindi, Lost & Found.

## 4. Layout Patterns
- **Cards**: White rounded (24px) rectangles, soft shadows.
- **Status Rows**: Avatar -> Name/Meta -> Status Badge -> Chevron.
- **Profile Banner**: Topmost section, Photo left, Name+Age right.

## 5. Onboarding
- **Login**: Logo, Welcome, Name, Phone, "Continue" button.
- **Join/Create**: Two large cards with distinct icons.
- **Medical Info**: Form with Age, Blood, Conditions, Emergency Contact + Consent toggle.

## 6. Key Screens
- **Home**: Profile banner, Dynamic Warning banner, Wari status, Quick Actions (2x2 grid), Emergency Help bar.
- **Map**: Full-screen with dynamic safety zones (Green/Yellow/Red) and facility list.
- **SOS**: Huge circular red button. subordinate quick-dial options.
- **Dindi**: Member list with proximity.
- **Lost & Found**: Social-feed cards with report entry point.