---
version: alpha
name: NQLa (نقلة) Design System
description: Arabic-first (RTL) Egyptian smart microbus transport design system built for Alexandria riders and drivers. Combines warm sand canvases, luminous frosted glassmorphism, soft-clay 3D illustrations, Marhey display + Alexandria UI typography, Western numerals, and full Light/Dark semantic theming across Flutter and Web.
colors:
  primary: "#3C7ED3"
  primary-strong: "#2D66B5"
  primary-pressed: "#245192"
  primary-deep: "#1C3E70"
  primary-light: "#83ABE2"
  primary-soft: "#DCE8F8"
  accent: "#F29A0E"
  accent-hover: "#D17E06"
  accent-soft: "#FFF7E8"
  accent-text: "#A65F09"
  canvas: "#F2F0EF"
  surface: "#FFFFFF"
  surface-raised: "#F8F7F6"
  subtle: "#EEF4FC"
  text-primary: "#0F2747"
  text-secondary: "#5A6886"
  text-tertiary: "#8A95AB"
  text-muted: "#5D5955"
  on-primary: "#FFFFFF"
  on-accent: "#0F2747"
  border-default: "#E6E3E1"
  border-strong: "#D3CFCC"
  success: "#1FA463"
  success-soft: "#E3F6EC"
  success-text: "#12784A"
  error: "#E5484D"
  error-soft: "#FDE7E7"
  error-text: "#B4232A"
  disabled-bg: "#E6E3E1"
  glass-fill: "rgba(255, 255, 255, 0.56)"
  glass-fill-strong: "rgba(255, 255, 255, 0.88)"
  dark-canvas: "#081222"
  dark-surface: "#0E1A30"
  dark-surface-raised: "#14233E"
  dark-brand: "#5F93DA"
  dark-brand-soft: "#1C2E4F"
  dark-accent: "#F8AC2A"
  dark-accent-soft: "#3D2509"
  dark-accent-text: "#FBC04F"
  dark-success-soft: "#0C3324"
  dark-success-text: "#7DD3A6"
  dark-error-soft: "#43161A"
  dark-error-text: "#F59A9C"
  dark-text-secondary: "#B5BDCC"
  dark-glass-fill: "rgba(255, 255, 255, 0.08)"
  dark-glass-fill-strong: "rgba(255, 255, 255, 0.16)"
typography:
  display-xl:
    fontFamily: Marhey
    fontSize: 44px
    fontWeight: 700
    lineHeight: 62px
    letterSpacing: 0px
  display-l:
    fontFamily: Marhey
    fontSize: 36px
    fontWeight: 700
    lineHeight: 50px
    letterSpacing: 0px
  display-m:
    fontFamily: Marhey
    fontSize: 30px
    fontWeight: 600
    lineHeight: 42px
    letterSpacing: 0px
  heading-h1:
    fontFamily: Alexandria
    fontSize: 26px
    fontWeight: 700
    lineHeight: 38px
    letterSpacing: 0px
  heading-h2:
    fontFamily: Alexandria
    fontSize: 22px
    fontWeight: 700
    lineHeight: 32px
    letterSpacing: 0px
  heading-h3:
    fontFamily: Alexandria
    fontSize: 19px
    fontWeight: 600
    lineHeight: 28px
    letterSpacing: 0px
  title-l:
    fontFamily: Alexandria
    fontSize: 17px
    fontWeight: 600
    lineHeight: 26px
    letterSpacing: 0px
  title-m:
    fontFamily: Alexandria
    fontSize: 15px
    fontWeight: 600
    lineHeight: 24px
    letterSpacing: 0px
  body-l:
    fontFamily: Alexandria
    fontSize: 17px
    fontWeight: 400
    lineHeight: 28px
    letterSpacing: 0px
  body-m:
    fontFamily: Alexandria
    fontSize: 15px
    fontWeight: 400
    lineHeight: 24px
    letterSpacing: 0px
  body-s:
    fontFamily: Alexandria
    fontSize: 13px
    fontWeight: 400
    lineHeight: 20px
    letterSpacing: 0px
  label-button:
    fontFamily: Alexandria
    fontSize: 17px
    fontWeight: 600
    lineHeight: 24px
    letterSpacing: 0px
  label-m:
    fontFamily: Alexandria
    fontSize: 14px
    fontWeight: 500
    lineHeight: 20px
    letterSpacing: 0px
  label-s:
    fontFamily: Alexandria
    fontSize: 12px
    fontWeight: 500
    lineHeight: 18px
    letterSpacing: 0px
  number-xl:
    fontFamily: Alexandria
    fontSize: 34px
    fontWeight: 700
    lineHeight: 42px
    letterSpacing: 0px
  number-m:
    fontFamily: Alexandria
    fontSize: 20px
    fontWeight: 600
    lineHeight: 28px
    letterSpacing: 0px
  caption:
    fontFamily: Alexandria
    fontSize: 12px
    fontWeight: 400
    lineHeight: 18px
    letterSpacing: 0px
rounded:
  xs: 6px
  sm: 10px
  md: 14px
  lg: 20px
  xl: 28px
  2xl: 36px
  full: 999px
spacing:
  0: 0px
  2: 2px
  4: 4px
  8: 8px
  12: 12px
  16: 16px
  20: 20px
  24: 24px
  32: 32px
  40: 40px
  48: 48px
  64: 64px
components:
  button-primary:
    backgroundColor: "{colors.primary-strong}"
    textColor: "{colors.on-primary}"
    typography: "{typography.label-button}"
    rounded: "{rounded.lg}"
    padding: "{spacing.16}"
    height: 56px
  button-primary-hover:
    backgroundColor: "{colors.primary-pressed}"
    textColor: "{colors.on-primary}"
    typography: "{typography.label-button}"
    rounded: "{rounded.lg}"
    padding: "{spacing.16}"
    height: 56px
  button-primary-active:
    backgroundColor: "{colors.primary-deep}"
    textColor: "{colors.on-primary}"
    typography: "{typography.label-button}"
    rounded: "{rounded.lg}"
    padding: "{spacing.16}"
    height: 56px
  button-secondary:
    backgroundColor: "{colors.primary-soft}"
    textColor: "{colors.primary-strong}"
    typography: "{typography.label-button}"
    rounded: "{rounded.lg}"
    padding: "{spacing.16}"
    height: 56px
  button-accent:
    backgroundColor: "{colors.accent}"
    textColor: "{colors.on-accent}"
    typography: "{typography.label-button}"
    rounded: "{rounded.lg}"
    padding: "{spacing.16}"
    height: 56px
  button-accent-hover:
    backgroundColor: "{colors.accent-hover}"
    textColor: "{colors.on-accent}"
    typography: "{typography.label-button}"
    rounded: "{rounded.lg}"
    padding: "{spacing.16}"
    height: 56px
  button-glass:
    backgroundColor: "{colors.glass-fill}"
    textColor: "{colors.text-primary}"
    typography: "{typography.label-m}"
    rounded: "{rounded.lg}"
    padding: "{spacing.12}"
    height: 44px
  button-ghost:
    backgroundColor: "{colors.surface}"
    textColor: "{colors.primary-strong}"
    typography: "{typography.label-m}"
    rounded: "{rounded.lg}"
    padding: "{spacing.12}"
  button-disabled:
    backgroundColor: "{colors.disabled-bg}"
    textColor: "{colors.text-muted}"
    typography: "{typography.label-m}"
    rounded: "{rounded.lg}"
    padding: "{spacing.12}"
  input-field:
    backgroundColor: "{colors.surface}"
    textColor: "{colors.text-primary}"
    typography: "{typography.body-m}"
    rounded: "{rounded.md}"
    padding: "{spacing.12}"
    height: 52px
    width: 342px
  input-field-focus:
    backgroundColor: "{colors.surface}"
    textColor: "{colors.text-primary}"
    typography: "{typography.body-m}"
    rounded: "{rounded.md}"
    padding: "{spacing.12}"
    height: 52px
  input-field-error:
    backgroundColor: "{colors.error-soft}"
    textColor: "{colors.error-text}"
    typography: "{typography.body-m}"
    rounded: "{rounded.md}"
    padding: "{spacing.12}"
    height: 52px
  status-chip-live:
    backgroundColor: "{colors.accent-soft}"
    textColor: "{colors.accent-text}"
    typography: "{typography.label-s}"
    rounded: "{rounded.full}"
    padding: "{spacing.4}"
  status-chip-success:
    backgroundColor: "{colors.success-soft}"
    textColor: "{colors.success-text}"
    typography: "{typography.label-s}"
    rounded: "{rounded.full}"
    padding: "{spacing.4}"
  status-chip-brand:
    backgroundColor: "{colors.primary-soft}"
    textColor: "{colors.primary-strong}"
    typography: "{typography.label-s}"
    rounded: "{rounded.full}"
    padding: "{spacing.4}"
  status-chip-neutral:
    backgroundColor: "{colors.subtle}"
    textColor: "{colors.text-secondary}"
    typography: "{typography.label-s}"
    rounded: "{rounded.full}"
    padding: "{spacing.4}"
  status-chip-error:
    backgroundColor: "{colors.error-soft}"
    textColor: "{colors.error-text}"
    typography: "{typography.label-s}"
    rounded: "{rounded.full}"
    padding: "{spacing.4}"
  route-card:
    backgroundColor: "{colors.surface}"
    textColor: "{colors.text-primary}"
    typography: "{typography.title-l}"
    rounded: "{rounded.xl}"
    padding: "{spacing.20}"
    width: 368px
  route-card-glass:
    backgroundColor: "{colors.glass-fill}"
    textColor: "{colors.text-primary}"
    typography: "{typography.title-l}"
    rounded: "{rounded.xl}"
    padding: "{spacing.20}"
    width: 368px
  bottom-nav:
    backgroundColor: "{colors.glass-fill-strong}"
    textColor: "{colors.text-secondary}"
    typography: "{typography.label-s}"
    rounded: "{rounded.full}"
    padding: "{spacing.8}"
    width: 342px
    height: 68px
  bottom-nav-active:
    backgroundColor: "{colors.primary-strong}"
    textColor: "{colors.on-primary}"
    typography: "{typography.label-s}"
    rounded: "{rounded.full}"
    padding: "{spacing.12}"
  progress-pill-active:
    backgroundColor: "{colors.primary}"
    rounded: "{rounded.full}"
    width: 28px
    height: 8px
  glass-sheet:
    backgroundColor: "{colors.glass-fill-strong}"
    textColor: "{colors.text-primary}"
    typography: "{typography.body-m}"
    rounded: "{rounded.2xl}"
    padding: "{spacing.24}"
  role-card:
    backgroundColor: "{colors.surface}"
    textColor: "{colors.text-primary}"
    typography: "{typography.title-m}"
    rounded: "{rounded.lg}"
    padding: "{spacing.16}"
  role-card-selected:
    backgroundColor: "{colors.primary-soft}"
    textColor: "{colors.primary-strong}"
    typography: "{typography.title-m}"
    rounded: "{rounded.lg}"
    padding: "{spacing.16}"
  badge-micro:
    backgroundColor: "{colors.surface-raised}"
    textColor: "{colors.text-secondary}"
    typography: "{typography.caption}"
    rounded: "{rounded.xs}"
    padding: "{spacing.2}"
  icon-tile:
    backgroundColor: "{colors.subtle}"
    textColor: "{colors.text-primary}"
    rounded: "{rounded.sm}"
    padding: "{spacing.8}"
    size: 36px
  hero-banner:
    backgroundColor: "{colors.canvas}"
    textColor: "{colors.text-primary}"
    typography: "{typography.display-xl}"
    rounded: "{rounded.2xl}"
    padding: "{spacing.48}"
  section-intro:
    backgroundColor: "{colors.surface}"
    textColor: "{colors.text-primary}"
    typography: "{typography.display-l}"
    padding: "{spacing.64}"
  onboarding-title:
    backgroundColor: "{colors.canvas}"
    textColor: "{colors.text-primary}"
    typography: "{typography.display-m}"
    padding: "{spacing.32}"
  screen-heading-h1:
    backgroundColor: "{colors.canvas}"
    textColor: "{colors.text-primary}"
    typography: "{typography.heading-h1}"
    padding: "{spacing.24}"
  screen-heading-h2:
    backgroundColor: "{colors.canvas}"
    textColor: "{colors.text-primary}"
    typography: "{typography.heading-h2}"
    padding: "{spacing.20}"
  screen-heading-h3:
    backgroundColor: "{colors.surface}"
    textColor: "{colors.text-primary}"
    typography: "{typography.heading-h3}"
    padding: "{spacing.16}"
  copy-lead:
    backgroundColor: "{colors.canvas}"
    textColor: "{colors.text-secondary}"
    typography: "{typography.body-l}"
    padding: "{spacing.16}"
  copy-meta:
    backgroundColor: "{colors.surface}"
    textColor: "{colors.text-secondary}"
    typography: "{typography.body-s}"
    padding: "{spacing.8}"
  fare-hero:
    backgroundColor: "{colors.surface}"
    textColor: "{colors.primary-strong}"
    typography: "{typography.number-xl}"
    padding: "{spacing.40}"
  fare-inline:
    backgroundColor: "{colors.surface}"
    textColor: "{colors.primary-strong}"
    typography: "{typography.number-m}"
    padding: "{spacing.0}"
  divider-hairline:
    backgroundColor: "{colors.border-default}"
    height: 1px
  dot-inactive:
    backgroundColor: "{colors.border-strong}"
    rounded: "{rounded.full}"
    size: 8px
  ambient-orb-sky:
    backgroundColor: "{colors.primary-light}"
    rounded: "{rounded.full}"
  status-dot-success:
    backgroundColor: "{colors.success}"
    rounded: "{rounded.full}"
    size: 8px
  status-dot-error:
    backgroundColor: "{colors.error}"
    rounded: "{rounded.full}"
    size: 8px
  dark-placeholder-hint:
    backgroundColor: "{colors.dark-surface}"
    textColor: "{colors.text-tertiary}"
    typography: "{typography.caption}"
  dark-screen:
    backgroundColor: "{colors.dark-canvas}"
    textColor: "{colors.canvas}"
    typography: "{typography.body-m}"
  dark-card:
    backgroundColor: "{colors.dark-surface}"
    textColor: "{colors.canvas}"
    typography: "{typography.title-l}"
    rounded: "{rounded.xl}"
    padding: "{spacing.20}"
  dark-card-raised:
    backgroundColor: "{colors.dark-surface-raised}"
    textColor: "{colors.dark-text-secondary}"
    typography: "{typography.body-s}"
    rounded: "{rounded.lg}"
    padding: "{spacing.16}"
  dark-button-primary:
    backgroundColor: "{colors.dark-brand}"
    textColor: "{colors.on-accent}"
    typography: "{typography.label-button}"
    rounded: "{rounded.lg}"
    padding: "{spacing.16}"
  dark-button-secondary:
    backgroundColor: "{colors.dark-brand-soft}"
    textColor: "{colors.primary-light}"
    typography: "{typography.label-button}"
    rounded: "{rounded.lg}"
    padding: "{spacing.16}"
  dark-button-accent:
    backgroundColor: "{colors.dark-accent}"
    textColor: "{colors.on-accent}"
    typography: "{typography.label-button}"
    rounded: "{rounded.lg}"
    padding: "{spacing.16}"
  dark-chip-live:
    backgroundColor: "{colors.dark-accent-soft}"
    textColor: "{colors.dark-accent-text}"
    typography: "{typography.label-s}"
    rounded: "{rounded.full}"
    padding: "{spacing.4}"
  dark-chip-success:
    backgroundColor: "{colors.dark-success-soft}"
    textColor: "{colors.dark-success-text}"
    typography: "{typography.label-s}"
    rounded: "{rounded.full}"
    padding: "{spacing.4}"
  dark-chip-error:
    backgroundColor: "{colors.dark-error-soft}"
    textColor: "{colors.dark-error-text}"
    typography: "{typography.label-s}"
    rounded: "{rounded.full}"
    padding: "{spacing.4}"
  dark-glass-card:
    backgroundColor: "{colors.dark-glass-fill}"
    rounded: "{rounded.xl}"
    padding: "{spacing.20}"
  dark-glass-sheet:
    backgroundColor: "{colors.dark-glass-fill-strong}"
    rounded: "{rounded.2xl}"
    padding: "{spacing.24}"
---

# NQLa (نقلة) — Design System Specification

> **Figma Source of Truth:** File `XPcD8udgh1v1fExnhZE0Yd` — [Design System Page (`26:252`)](https://www.figma.com/design/XPcD8udgh1v1fExnhZE0Yd?node-id=26-252) and [01. Onboarding & Auth (`0:1`)](https://www.figma.com/design/XPcD8udgh1v1fExnhZE0Yd?node-id=0-1).

## Overview

**NQLa (نقلة)** is an intelligent microbus transport platform built specifically for Egyptian commuters and drivers, launching in **Alexandria (الإسكندرية)**. Unlike generic blue-and-white ride-hailing templates, NQLa feels unmistakably local, warm, tactile, and immediately legible in bright Egyptian sunlight or at night along the Corniche.

Four visual pillars define every screen:

1. **Warm Sand & Coastal Blue Identity:** Built on a warm limestone off-white canvas (`#F2F0EF`) rather than sterile pure white, anchored by NQLa Primary Blue (`#3C7ED3`), Alexandria Sky (`#83ABE2`), deep Ink Navy (`#0F2747`) for effortless reading contrast, and a warm Amber accent (`#F29A0E`) reserved for live arrivals, urgent status, and celebratory CTAs.
2. **Purposeful Glassmorphism (Budgeted for Flutter):** Frosted translucent layers (`Glass/Default` blur 24px, `Glass/Strong` blur 40px) sit *only* over colorful ambient mesh orbs or live transit maps—never on flat solid backgrounds, lists, or form inputs—paired with an explicit solid fallback (`bg/surface`) for budget Android phones.
3. **Bespoke Soft-Clay 3D Illustrations:** A cohesive family of toy-like, matte-plastic/clay 3D renders celebrating local transit culture (the white Toyota HiAce Egyptian microbus with NQLa blue stripe, Citadel of Qaitbay, route pins, glass tickets). Reserved for high-emotion moments: Splash, Onboarding, Empty States, Booking Success, and City Promos.
4. **Arabic-First (RTL) Modern-Playful Typography:** Designed natively right-to-left in Egyptian colloquial Arabic (**العامية المصرية**). **Marhey** brings a friendly, modern-playful character to hero headlines; **Alexandria** delivers crisp geometric clarity across every UI label, body paragraph, and Western numeral (`0–9`).

---

## Colors

### Brand Rationale & Accessibility Rules

Our palette expands three core brand colors (`#3C7ED3`, `#83ABE2`, `#F2F0EF`) into a complete, accessible system supporting both **Light** and **Dark** modes via Figma Variables (`Primitives` → `Color` semantic aliases).

- **Why Ink Navy (`#0F2747`) is mandatory for text:** Pure `#3C7ED3` on `#F2F0EF` yields only `3.56:1` contrast (fails WCAG AA for body text), and `#83ABE2` on white yields `2.36:1` (never valid for text). All reading text uses `#0F2747` (`13.19:1` on canvas, `14.98:1` on white surface) or `#5A6886` (`4.92:1` on canvas).
- **Why `#3C7ED3` vs. `#2D66B5`:** White `#FFFFFF` on `#3C7ED3` (`blue/500`, `bg/brand`) achieves `4.10:1`—used in Figma for brand graphics, progress pills, ambient orbs, and large bold `17px+` buttons—while `bg/brand-strong` (`#2D66B5`, `blue/600`) achieves **`5.71:1`** (strict WCAG AA `≥ 4.5:1` for any text size, including `12px` active Bottom Nav labels and sunlit outdoor legibility), stepping to `blue/700` (`#245192`, `7.87:1`) on hover and `blue/800` (`#1C3E70`, `10.8:1`) on active press. Production code should prefer `bg/brand-strong` (`#2D66B5`) whenever white text sits on solid brand blue.
- **Disabled & Placeholder Contrast Note:** Figma's `text/disabled` (`ink/300` `#B5BDCC`) on `bg/disabled` (`sand/200` `#E6E3E1`) is intentionally muted (`1.48:1`, exempt under WCAG 2.1 SC 1.4.3 for inactive controls); for sunlit accessibility fallback use `sand/600` (`#5D5955`, `5.43:1` on `sand/200`). Similarly, `text/tertiary` (`ink/400` `#8A95AB`, `3.01:1` on white, `5.76:1` on `night/900`) is reserved for non-essential placeholder hints/dividers—never meaningful instructions.
- **Why Warm Amber (`#F29A0E`):** Breaks the cool blue dominance so live microbus arrivals (`مباشر · 4 دقايق`), seat alerts, and primary onboarding finish CTAs command instant attention. Always pair amber fills with dark `ink/900` (`#0F2747`, `6.71:1` in Light, `7.80:1` in Dark)—never white text on amber.
- **Role of Sky (`#83ABE2`):** Ambient gradient orbs, 3D illustration accents, focus rings (`border/focus`), and Dark Mode `text/brand` (`5.72:1` on `night/700`). Never use `#83ABE2` as text on light surfaces.

### Primitive Palette (`Primitives` Collection — 63 Variables)

Primitives have empty Figma picker scopes (`[]`) except `alpha/*` (`EFFECT_COLOR`). Always consume semantic tokens in UI code.

| Family | Scale Tokens & Exact Hex Values |
|---|---|
| **Blue (Brand)** | `50`: `#EEF4FC` · `100`: `#DCE8F8` · `200`: `#BBD3F1` · `300`: `#83ABE2` *(Sky)* · `400`: `#5F93DA` · `500`: `#3C7ED3` *(Primary)* · `600`: `#2D66B5` · `700`: `#245192` · `800`: `#1C3E70` · `900`: `#142C50` |
| **Amber (Warm Accent)** | `50`: `#FFF7E8` · `100`: `#FEEBC6` · `200`: `#FDD68A` · `300`: `#FBC04F` · `400`: `#F8AC2A` · `500`: `#F29A0E` *(Accent)* · `600`: `#D17E06` · `700`: `#A65F09` · `800`: `#7D470E` · `900`: `#3D2509` |
| **Sand (Warm Neutrals)** | `0`: `#FFFFFF` · `50`: `#F8F7F6` · `100`: `#F2F0EF` *(Canvas)* · `200`: `#E6E3E1` · `300`: `#D3CFCC` · `400`: `#A9A4A0` · `500`: `#7D7874` · `600`: `#5D5955` |
| **Ink (Cool Navy Text)** | `100`: `#EBEEF3` · `200`: `#D6DBE4` · `300`: `#B5BDCC` · `400`: `#8A95AB` · `600`: `#5A6886` · `700`: `#33476A` · `800`: `#1E3558` · `900`: `#0F2747` |
| **Night (Dark Surfaces)** | `600`: `#2A4068` · `700`: `#1C2E4F` · `800`: `#14233E` · `900`: `#0E1A30` · `950`: `#081222` |
| **Green (Success)** | `100`: `#E3F6EC` · `300`: `#7DD3A6` · `500`: `#1FA463` · `700`: `#12784A` · `900`: `#0C3324` |
| **Red (Error)** | `100`: `#FDE7E7` · `300`: `#F59A9C` · `400`: `#EE6B6F` · `500`: `#E5484D` · `700`: `#B4232A` · `900`: `#43161A` |
| **Alpha (Glass & Shadow)** | `white-8`: `#FFFFFF` 8% · `white-16`: 16% · `white-24`: 24% · `white-56`: 56% · `white-72`: 72% · `white-88`: 88% · `night-56`: `#081222` 56% · `night-72`: 72% · `ink-8`: `#0F2747` 8% · `ink-16`: 16% · `blue-24`: `#3C7ED3` 24% |

### Semantic Color Tokens (`Color` Collection — 44 Variables, Light & Dark Modes)

| Figma Token | Light Mode (Alias → Value) | Dark Mode (Alias → Value) | Web CSS Syntax | Flutter / Android Syntax | Role |
|---|---|---|---|---|---|
| `bg/canvas` | `sand/100` `#F2F0EF` | `night/950` `#081222` | `var(--nq-bg-canvas)` | `NqColors.bgCanvas` | Root page scaffold |
| `bg/surface` | `sand/0` `#FFFFFF` | `night/900` `#0E1A30` | `var(--nq-bg-surface)` | `NqColors.bgSurface` | Solid cards, inputs, low-end glass fallback |
| `bg/surface-raised` | `sand/50` `#F8F7F6` | `night/800` `#14233E` | `var(--nq-bg-surface-raised)` | `NqColors.bgSurfaceRaised` | Elevated secondary panels |
| `bg/subtle` | `blue/50` `#EEF4FC` | `night/800` `#14233E` | `var(--nq-bg-subtle)` | `NqColors.bgSubtle` | Icon tiles, neutral chips, summary pills |
| `bg/brand` | `blue/500` `#3C7ED3` | `blue/400` `#5F93DA` | `var(--nq-bg-brand)` | `NqColors.bgBrand` | Primary CTA fill, active nav pill, brand orbs |
| `bg/brand-strong` | `blue/600` `#2D66B5` | `blue/500` `#3C7ED3` | `var(--nq-bg-brand-strong)` | `NqColors.bgBrandStrong` | Primary hover/pressed & accessible solid brand |
| `bg/brand-soft` | `blue/100` `#DCE8F8` | `night/700` `#1C2E4F` | `var(--nq-bg-brand-soft)` | `NqColors.bgBrandSoft` | Secondary button, selected role card, brand chip |
| `bg/brand-light` | `blue/300` `#83ABE2` | `blue/300` `#83ABE2` | `var(--nq-bg-brand-light)` | `NqColors.bgBrandLight` | Sky ambient mesh orbs & decorative highlights |
| `bg/accent` | `amber/500` `#F29A0E` | `amber/400` `#F8AC2A` | `var(--nq-bg-accent)` | `NqColors.bgAccent` | Warm CTA fill, live indicator dot, warm orbs |
| `bg/accent-soft` | `amber/50` `#FFF7E8` | `amber/900` `#3D2509` | `var(--nq-bg-accent-soft)` | `NqColors.bgAccentSoft` | Live ETA chip background, eyebrow tag |
| `bg/success` | `green/500` `#1FA463` | `green/500` `#1FA463` | `var(--nq-bg-success)` | `NqColors.bgSuccess` | Available-seats indicator dot |
| `bg/success-soft` | `green/100` `#E3F6EC` | `green/900` `#0C3324` | `var(--nq-bg-success-soft)` | `NqColors.bgSuccessSoft` | Success chip / verified account badge fill |
| `bg/error` | `red/500` `#E5484D` | `red/400` `#EE6B6F` | `var(--nq-bg-error)` | `NqColors.bgError` | Bus-full indicator dot, destructive dot |
| `bg/error-soft` | `red/100` `#FDE7E7` | `red/900` `#43161A` | `var(--nq-bg-error-soft)` | `NqColors.bgErrorSoft` | Error input fill & error chip background |
| `bg/warning-soft` | `amber/100` `#FEEBC6` | `amber/900` `#3D2509` | `var(--nq-bg-warning-soft)` | `NqColors.bgWarningSoft` | Crowd/delay warning banners |
| `bg/disabled` | `sand/200` `#E6E3E1` | `night/700` `#1C2E4F` | `var(--nq-bg-disabled)` | `NqColors.bgDisabled` | Disabled control background |
| `bg/overlay` | `alpha/night-56` 56% | `alpha/night-72` 72% | `var(--nq-bg-overlay)` | `NqColors.bgOverlay` | Modal & bottom-sheet scrim backdrop |
| `glass/fill` | `alpha/white-56` 56% | `alpha/white-8` 8% | `var(--nq-glass-fill)` | `NqColors.glassFill` | Default frosted glass cards (`Glass/Default`) |
| `glass/fill-strong` | `alpha/white-88` 88% | `alpha/white-16` 16% | `var(--nq-glass-fill-strong)` | `NqColors.glassFillStrong` | Heavy frost sheets, bottom nav (`Glass/Strong`) |
| `glass/stroke` | `alpha/white-72` 72% | `alpha/white-16` 16% | `var(--nq-glass-stroke)` | `NqColors.glassStroke` | Luminous `1–1.5px` glass rim border |
| `text/primary` | `ink/900` `#0F2747` | `sand/100` `#F2F0EF` | `var(--nq-text-primary)` | `NqColors.textPrimary` | All primary headings, body text, input values |
| `text/secondary` | `ink/600` `#5A6886` | `ink/300` `#B5BDCC` | `var(--nq-text-secondary)` | `NqColors.textSecondary` | Subtitles, route descriptions, helper text |
| `text/tertiary` | `ink/400` `#8A95AB` | `ink/400` `#8A95AB` | `var(--nq-text-tertiary)` | `NqColors.textTertiary` | Placeholders, dividers, subtle timestamps |
| `text/disabled` | `ink/300` `#B5BDCC` | `ink/600` `#5A6886` | `var(--nq-text-disabled)` | `NqColors.textDisabled` | Inactive/disabled button labels |
| `text/brand` | `blue/600` `#2D66B5` | `blue/300` `#83ABE2` | `var(--nq-text-brand)` | `NqColors.textBrand` | Inline links, fares, selected role titles |
| `text/accent` | `amber/700` `#A65F09` | `amber/300` `#FBC04F` | `var(--nq-text-accent)` | `NqColors.textAccent` | Live ETA & warm chip text |
| `text/on-brand` | `sand/0` `#FFFFFF` | `sand/0` `#FFFFFF` | `var(--nq-text-on-brand)` | `NqColors.textOnBrand` | Text on primary blue CTAs and active pills |
| `text/on-accent` | `ink/900` `#0F2747` | `ink/900` `#0F2747` | `var(--nq-text-on-accent)` | `NqColors.textOnAccent` | Text & icons on warm amber CTAs (always dark) |
| `text/success` | `green/700` `#12784A` | `green/300` `#7DD3A6` | `var(--nq-text-success)` | `NqColors.textSuccess` | Available-seat & verified status labels |
| `text/error` | `red/700` `#B4232A` | `red/300` `#F59A9C` | `var(--nq-text-error)` | `NqColors.textError` | Validation messages & bus-full chips |
| `border/default` | `sand/200` `#E6E3E1` | `night/700` `#1C2E4F` | `var(--nq-border-default)` | `NqColors.borderDefault` | Default `1px` card, input, and divider stroke |
| `border/strong` | `sand/300` `#D3CFCC` | `night/600` `#2A4068` | `var(--nq-border-strong)` | `NqColors.borderStrong` | Unselected radio rings & inactive progress dots |
| `border/brand` | `blue/500` `#3C7ED3` | `blue/400` `#5F93DA` | `var(--nq-border-brand)` | `NqColors.borderBrand` | Focused `2px` input border & selected role card |
| `border/error` | `red/500` `#E5484D` | `red/400` `#EE6B6F` | `var(--nq-border-error)` | `NqColors.borderError` | Error input `1.5px` stroke |
| `border/focus` | `blue/300` `#83ABE2` | `blue/300` `#83ABE2` | `var(--nq-border-focus)` | `NqColors.borderFocus` | Outer keyboard/accessibility focus halo |
| `icon/primary` | `ink/900` `#0F2747` | `sand/100` `#F2F0EF` | `var(--nq-icon-primary)` | `NqColors.iconPrimary` | Default icon stroke (`Icon/*` masters) |
| `icon/secondary` | `ink/600` `#5A6886` | `ink/300` `#B5BDCC` | `var(--nq-icon-secondary)` | `NqColors.iconSecondary` | Unfocused input icons & inactive nav tabs |
| `icon/brand` | `blue/500` `#3C7ED3` | `blue/300` `#83ABE2` | `var(--nq-icon-brand)` | `NqColors.iconBrand` | Focused input icons, bus badges, city pins |
| `icon/accent` | `amber/500` `#F29A0E` | `amber/400` `#F8AC2A` | `var(--nq-icon-accent)` | `NqColors.iconAccent` | Live & promotional icons |
| `icon/on-brand` | `sand/0` `#FFFFFF` | `sand/0` `#FFFFFF` | `var(--nq-icon-on-brand)` | `NqColors.iconOnBrand` | Icons inside Primary blue CTAs & active nav |
| `icon/success` | `green/500` `#1FA463` | `green/300` `#7DD3A6` | `var(--nq-icon-success)` | `NqColors.iconSuccess` | Checkmarks & confirmation badges |
| `icon/error` | `red/500` `#E5484D` | `red/400` `#EE6B6F` | `var(--nq-icon-error)` | `NqColors.iconError` | Error field icons |
| `shadow/brand` | `alpha/blue-24` 24% | `alpha/night-56` 56% | `var(--nq-shadow-brand)` | `NqColors.shadowBrand` | Primary CTA soft colored glow |
| `shadow/soft` | `alpha/ink-8` 8% | `alpha/night-56` 56% | `var(--nq-shadow-soft)` | `NqColors.shadowSoft` | Neutral ink-tinted elevation shadows |

---

## Typography

### Font Pairing Rationale (`Typography` Collection)

- **Display Font (`font/display` → `Marhey`, Google Fonts):** Modern geometric display typeface with a subtly playful Egyptian flair. Used **exclusively** for high-impact emotional headlines (`Display/XL`, `Display/L`, `Display/M` and the `54px` Splash / `42px` Auth wordmark `نقلة`). Never use Marhey for body copy, buttons, or small labels.
- **UI & Body Font (`font/body` → `Alexandria`, Google Fonts):** Named after our launch city, Alexandria offers crisp geometric Arabic letterforms and matching Latin/Western digits (`0–9`) with strong readability at `12px–26px`. Handles 100% of navigation, forms, cards, fares, and paragraphs.

### Mandatory Arabic Typography Rules

1. **Larger Arabic sizing (+1–2px):** Arabic glyphs appear optically smaller than Latin at equal pixel sizes. Minimum body text is `15px` (`Body/M`), primary button labels are `17px` (`Label/Button`), and secondary captions never drop below `12px`.
2. **Generous line-height (`1.4× – 1.65×`):** Required so Arabic diacritics, ascenders, and descenders never clip vertically inside buttons or wrapped cards.
3. **Strict `letterSpacing: 0px`:** Arabic is a cursive connected script; positive or negative tracking breaks letter ligatures. Never apply `letter-spacing` or decorative *kashida* (`ـ`) stretching.
4. **Western Numerals (`0–9`) Everywhere:** Fares (`12.50 ج.م`), timestamps (`08:45 ص`), route numbers (`خط 24`), ETAs (`4 دقايق`), and phone numbers (`+20 010 1234 5678`) always use Western digits for instant scannability while commuting.
5. **Bidi Safety:** Start Arabic paragraphs with an Arabic word (or prefix with RLM `\u200F`), and isolate phone numbers or mixed tokens in separate flex/row text nodes so digits never invert (`010 1234 5678`, never `5678 1234 010`).

### Complete Type Scale (17 Figma Text Styles)

| Figma Style | Token Key | Font Family | Weight | Size / Line-Height | Usage Example |
|---|---|---|---|---|---|
| `Display/XL` | `display-xl` | Marhey | Bold (700) | `44px / 62px` | `رايح فين النهارده؟` (Hero cover) |
| `Display/L` | `display-l` | Marhey | Bold (700) | `36px / 50px` | `أهلاً بيك في نقلة!` (Success, section titles) |
| `Display/M` | `display-m` | Marhey | SemiBold (600) | `30px / 42px` | `أهلاً بيك من تاني` (Onboarding & Auth greetings) |
| `Heading/H1` | `heading-h1` | Alexandria | Bold (700) | `26px / 38px` | `اختار خطك واركب على طول` (Main screen headers) |
| `Heading/H2` | `heading-h2` | Alexandria | Bold (700) | `22px / 32px` | `إنشاء حساب جديد` (Nav bar & modal titles) |
| `Heading/H3` | `heading-h3` | Alexandria | SemiBold (600) | `19px / 28px` | `الرحلات الأخيرة` (Card & section sub-headers) |
| `Title/L` | `title-l` | Alexandria | SemiBold (600) | `17px / 26px` | `سيدي جابر ← المنشية` (Route titles, role cards) |
| `Title/M` | `title-m` | Alexandria | SemiBold (600) | `15px / 24px` | `خط 24 — الكورنيش` (Compact list item titles) |
| `Body/L` | `body-l` | Alexandria | Regular (400) | `17px / 28px` | Lead onboarding / hero subcopy |
| `Body/M` | `body-m` | Alexandria | Regular (400) | `15px / 24px` | Default reading copy, input field values |
| `Body/S` | `body-s` | Alexandria | Regular (400) | `13px / 20px` | Route subtitles, secondary metadata |
| `Label/Button` | `label-button` | Alexandria | SemiBold (600) | `17px / 24px` | Large CTA buttons (`احجز مكانك`, `تسجيل الدخول`) |
| `Label/M` | `label-m` | Alexandria | Medium (500) | `14px / 20px` | Medium buttons, input labels, text links |
| `Label/S` | `label-s` | Alexandria | Medium (500) | `12px / 18px` | Status chips, bottom nav active label, step pills |
| `Number/XL` | `number-xl` | Alexandria | Bold (700) | `34px / 42px` | `12.50 ج.م` (Wallet balance, trip fare total) |
| `Number/M` | `number-m` | Alexandria | SemiBold (600) | `20px / 28px` | `12.50 ج.م` / `08:45 ص` (Route card inline fares) |
| `Caption` | `caption` | Alexandria | Regular (400) | `12px / 18px` | Helper hints, walk distance (`180 متر`), legal terms |

---

## Layout

### Mobile Grid & Safe Areas (`Layout` Collection)

- **Reference Mobile Viewport:** `390 × 844px` (iPhone 15/16 baseline, scales fluidly in Flutter `MediaQuery` / `SafeArea`).
- **Outer Screen Margin:** `24px` (`space/24`) left & right, leaving a `342px` core content column for forms, inputs, and full-width buttons.
- **Floating Glass Cards:** `16px` (`space/16`) side inset (`358px` wide), anchored `36px` above screen bottom to clear the `28px` `Mobile/HomeIndicator`.
- **Top Chrome:** `50px` `Mobile/StatusBar` (`9:41` left, signal/wifi/battery right), followed by `6–8px` breathing room before the top utility/nav bar (`40–42px` tall).
- **4px Spatial Scale:** `space/0` (`0px`), `space/2` (`2px`), `space/4` (`4px`), `space/8` (`8px` — icon-to-label gap, chip spacing), `space/12` (`12px` — form field gap, role card gutter, medium button vertical padding), `space/16` (`16px` — large button vertical padding, card section spacing), `space/20` (`20px` — Route Card internal padding), `space/24` (`24px` — screen margin, sheet padding, large button horizontal padding), `space/32` (`32px`), `space/40` (`40px`), `space/48` (`48px`), `space/64` (`64px`).

### Native RTL (Right-to-Left) Mirroring Contract

All layouts are designed **Arabic-only, RTL natively** (`Directionality(textDirection: TextDirection.rtl)` in Flutter):

- **Navigation:** Back button (`Icon/ArrowRight` →) sits at **top-right**; utility actions (`تخطّي`, city badge, brand pill) sit at **top-left**.
- **Forward Progression:** Primary CTA arrows use `Icon/ArrowLeft` (`←`) positioned to the **left** of the Arabic label (`← تسجيل الدخول`), pointing in the RTL reading/advancement direction. Route arrows read right-to-left (`سيدي جابر ← المنشية`).
- **Progress Indicators:** Step 1 active pill starts on the **right** (`• • ━━━`), step 2 in the middle (`• ━━━ •`), step 3 on the **left** (`━━━ • •`).
- **Tab Order (Bottom Nav):** Right-to-left priority: `الرئيسية` (Home) → `الخطوط` (Routes) → `التذاكر` (Tickets) → `حسابي` (Profile).
- **Forms & Cards:** Field labels right-aligned; leading icons (`Icon/Phone`, `Icon/Lock`, `Icon/Bus`) anchor on the **right**; secondary info (prices, `نسيت كلمة السر؟`, radio checks) anchors on the **left**.
- **Never Mirror:** Brand wordmark (`نقلة`), Western numerals (`0–9`), phone numbers (`+20 010 1234 5678`), Google logo, and 3D microbus lighting direction (key light always top-left).

---

## Elevation & Depth

Depth in NQLa blends **tinted ink-navy shadows**, **colored CTA glows**, and **frosted glass layers** (`7` official Figma Effect Styles). Never use pure black `#000000` shadows; all neutral shadows tint with `ink/900` (`#0F2747` at `8%` in Light, `night/950` `#081222` at `56%` in Dark).

### Complete Effect Styles Specification

| Effect Style | Blur / Layers | Exact Recipe | When to Use |
|---|---|---|---|
| `Glass/Default` | Background Blur `24px` (`blur/glass`) | Backdrop blur `24px` + Drop shadow `(0, 8, blur 24, spread -4, #0F2747 8%)` + Inner specular top rim `(0, 1, blur 0, #FFFFFF 70%)`. Pair with `glass/fill` + `1–1.25px` `glass/stroke`. | Floating map route cards, glass buttons, 3D halo rings, floating map status chips. |
| `Glass/Strong` | Background Blur `40px` (`blur/glass-strong`) | Backdrop blur `40px` + Drop shadow `(0, 16, blur 40, spread -8, #0F2747 8%)` + Inner specular top rim `(0, 1, blur 0, #FFFFFF 80%)`. Pair with `glass/fill-strong` + `1.25–1.5px` `glass/stroke`. | Onboarding bottom cards, Auth bottom sheet, floating Bottom Navigation capsule over maps. |
| `Elevation/1` | Soft rest shadow | Drop shadow `(0, 2, blur 8, spread 0, #0F2747 8%)`. | Focused inputs, selected role cards, Google button, resting cards on `bg/canvas`. |
| `Elevation/2` | Floating solid shadow | Drop shadow `(0, 8, blur 24, spread -4, #0F2747 8%)`. | Solid `Route Card` in scrollable lists, dropdown menus, low-end Android fallback cards. |
| `Elevation/3` | Modal depth shadow | Drop shadow `(0, 16, blur 48, spread -8, #0F2747 8%)`. | Modals, dialogs, mobile device frames. |
| `Glow/Brand` | Primary CTA aura | Drop shadow `(0, 10, blur 24, spread -6, #3C7ED3 24%)` (`shadow/brand`). | Default `Button` (`Style=Primary`) & active `Bottom Nav` pill. |
| `Glow/Accent` | Warm amber aura | Drop shadow `(0, 10, blur 24, spread -6, #F29A0E 40%)`. | Default `Button` (`Style=Accent`) & live arrival spotlight. |

### Glassmorphism & Flutter Performance Budget

1. **No Glass Without Color Behind It:** Glass on flat `#F2F0EF` looks washed out. Every screen using glass MUST sit over either (a) a live map, or (b) 2–3 layered ambient ellipses (`240–320px`, `LAYER_BLUR 90–115px`) filled with `bg/brand`, `bg/brand-light`, and `bg/accent` so the frosted card refracts warm-and-cool glow.
2. **Low-End Android Fallback (Critical for Egypt):** In Flutter, `BackdropFilter(filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24))` is GPU-expensive when stacked on budget Android devices. Limit live `BackdropFilter` to **at most 2–3 large persistent surfaces per screen** (Bottom Nav, active map card, bottom sheet). Never place `BackdropFilter` inside `ListView.builder` rows or text inputs. Provide a runtime flag (`NqPerformance.enableGlass`) that cleanly swaps `Glass/Default` → solid `bg/surface` + `border/default` + `Elevation/2` with zero layout shift.
3. **Dark Mode Frosted Pill Contrast:** When placing small pills (`1 / 3`, `الإسكندرية`) over bright ambient blue orbs in Dark Mode, use `text/primary` (`#F2F0EF`) rather than `text/brand` (`#83ABE2`) to guarantee crisp legibility.

---

## Shapes

### Rounded Geometry System

NQLa uses **generous, friendly curvature** echoing the rounded silhouettes of our soft-clay 3D microbus and glass capsules. Never mix sharp `0–2px` corners with `28–36px` cards.

| Token | Value | Primary Application |
|---|---|---|
| `rounded.xs` (`radius/xs`) | `6px` | Micro badges, inline progress track bars |
| `rounded.sm` (`radius/sm`) | `10px` | Icon tiles (`36×36`), small inner badges |
| `rounded.md` (`radius/md`) | `14px` | Input boxes (`52px` tall), bus icon container (`44×44`) |
| `rounded.lg` (`radius/lg`) | `20px` | All Buttons, Google Sign In button, Role Selector cards, summary strips |
| `rounded.xl` (`radius/xl`) | `28px` | Route Cards (Solid & Glass), documentation cards |
| `rounded.2xl` (`radius/2xl`) | `36px` | Onboarding floating glass cards, Auth bottom sheets (top corners `36px`, bottom `0px`) |
| `rounded.full` (`radius/full`) | `999px` | Status Chips, Bottom Nav capsule, circular Back buttons, step pills, progress dots |

### 3D Soft-Clay Illustration Style Bible (`Master Assets — 3D Illustrations`, `55:277`)

To guarantee visual consistency when generating or commissioning new 3D assets, every illustration MUST follow this exact specification:

- **Material & Finish:** Soft clay / matte satin plastic 3D render with chunky rounded forms, gentle subsurface softness, and optional frosted light-blue translucent glass parts (windows, ticket card, magnifying lens).
- **Camera & Framing:** 3/4 isometric-style angle from slightly above, subject centered occupying ~70% of a `1:1` transparent PNG (`512×512` exported, crisp cutout with soft ink-navy contact shadow underneath, zero flat background box).
- **Lighting:** Soft studio key light from **top-left**, warm fill bounce, zero harsh specular glare.
- **Strict Palette Lock:** Only `#3C7ED3` (primary blue), `#83ABE2` (light blue/frosted glass), `#F2F0EF` / `#FFFFFF` (clay off-white), `#0F2747` (navy trim/tires/details), and `#F29A0E` (small amber accents: headlights, coins, sparkles, secondary pin). **No other hues, no embedded text, no logos.**

| Component Name | Figma ID | Subject & Usage Context |
|---|---|---|
| `3D/Microbus` | `55:280` | White Toyota HiAce Egyptian microbus with NQLa blue stripe & amber headlights — Splash hero, Onboarding 1, Cover. |
| `3D/RoutePin` | `55:282` | Blue location pin on rounded map tile with dotted route to amber destination pin — Onboarding 2, Live Tracking promos. |
| `3D/Qaitbay` | `55:284` | Stylized Citadel of Qaitbay (Alexandria) with blue sea waves — Sign In city hero, Alexandria welcome promos. |
| `3D/WalletTicket` | `55:286` | Blue wallet with floating frosted-glass ticket card and two amber coins — Onboarding 3, Wallet & Fares empty/promo states. |
| `3D/SuccessCheck` | `55:288` | Angled white smartphone with blue checkmark badge & amber sparkles — Account Created & Booking Confirmed screens. |
| `3D/EmptySearch` | `55:290` | Frosted-glass magnifying glass over blue bus-stop signpost (icon only, no text) — No routes found / empty search states. |

---

## Motion & Micro-interaction

Motion in NQLa feels **light, buoyant, and responsive**—like gliding along the Corniche, never sluggish or bouncy-gimmicky.

- **Duration Scale:**
  - `fast` (`150ms`): Button press scale (`0.97`), chip selection, input border focus transition, icon color swap.
  - `base` (`240ms`): Bottom nav active pill morph, role card selection, tab cross-fade, toast slide-in.
  - `slow` (`360ms`): Bottom sheet rise, Onboarding slide transitions, 3D illustration gentle entrance float (`translateY: 12px → 0`, `opacity: 0 → 1`).
- **Easing Curves:**
  - Standard UI transitions: `cubic-bezier(0.22, 1, 0.36, 1)` (Flutter: `Curves.easeOutCubic`).
  - Bottom sheets & floating glass overlays: `cubic-bezier(0.16, 1, 0.3, 1)` (Flutter: `Curves.fastOutSlowIn`).
  - Microbus live-ETA dot pulse: `1800ms ease-in-out infinite` subtle opacity/scale pulse (`1.0 → 1.35`) on `Status Chip (Tone=Live)`.
- **RTL Navigation Direction:** Forward page pushes slide in from the **left** (matching the RTL `←` arrow); back pops slide out toward the **left** revealing the previous screen from the right.
- **Reduced Motion & Performance:** Respect `MediaQuery.disableAnimationsOf(context)` / `prefers-reduced-motion: reduce` by collapsing translations into `150ms` cross-fades and pausing live dot pulses.

---

## Voice & Content Strategy

NQLa speaks **warm, concise Egyptian colloquial Arabic (العامية المصرية)**—like a helpful Alexandrian friend who knows every microbus stop, never stiff bureaucratic Modern Standard Arabic (الفصحى الرسمية).

| Context | Do (Egyptian Friendly) | Don't (Stiff / Formal) |
|---|---|---|
| Sign In Greeting | `أهلاً بيك من تاني` / `سجّل دخولك عشان تكمّل مشوارك` | `مرحباً بعودتك، يُرجى تسجيل الدخول للمتابعة` |
| Missing Account | `مش عندك حساب؟ سجّل دلوقتي` | `ليس لديك حساب؟ قم بإنشاء حساب الآن` |
| Onboarding Hero | `ميكروباصك في إيدك` / `تابعه وهو جاي` | `تتبع حافلات النقل الجماعي عبر الخريطة` |
| Primary CTAs | `احجز مكانك` · `يلا نبدأ` · `اركب دلوقتي` · `ابدأ أول مشوار` | `تأكيد الحجز` · `بدء الاستخدام` |
| Live Status | `مباشر · 4 دقايق` · `3 أماكن فاضية` · `العربية كاملة` | `متبقي ٤ دقائق للوصول` · `المقاعد مكتملة` |
| Empty / Error | `مفيش نتايج قريبة` · `رقم الموبايل لازم يكون 11 رقم` | `لم يتم العثور على نتائج` · `صيغة الهاتف غير صالحة` |
| Role Labels | `راكب` (`احجز مكانك وتابع خطك`) · `سواق` (`تابع الركاب والوردية`) | `مستخدم راكب` · `قائد مركبة` |

**Formatting Standards:**
- Currency: `12.50 ج.م` (Western digits + space + `ج.م`).
- Time: `08:45 ص` / `06:30 م`.
- Phone numbers: `+20 010 1234 5678` (11-digit Egyptian mobile `010`/`011`/`012`/`015`, isolated LTR).
- Route display: `سيدي جابر ← المنشية` (`خط 24 · طريق الكورنيش`).

---

## Components

All master components live on the right column (`x = 1560`) of the **Design System** Figma page (`26:252`), fully bound to semantic Light/Dark variables so switching variable mode re-themes every component automatically.

**Codebase Integration Targets:**
- Flutter mobile app entry & future theme/widgets targets: `@apps/mobile-app/lib/main.dart`, `@apps/mobile-app/lib/core/theme/.gitkeep`, `@apps/mobile-app/lib/shared/widgets/.gitkeep`
- Admin Web Dashboard existing UI primitives & stylesheet (aligning tokens when unifying web/mobile): `@apps/admin_dashboard_web/src/components/ui.tsx`, `@apps/admin_dashboard_web/src/styles.css`

### 1. Vector Icons (`Master Assets — Icons`, `59:121` — 16 Components)
- `24 × 24px` Lucide-style rounded `2px` strokes, default stroke bound to `icon/primary`.
- Inventory: `Icon/Bus` (`59:126`), `Icon/Pin` (`59:130`), `Icon/ArrowLeft` (`59:133`), `Icon/ArrowRight` (`59:136`), `Icon/Search` (`59:140`), `Icon/Ticket` (`59:143`), `Icon/Wallet` (`59:147`), `Icon/User` (`59:151`), `Icon/Home` (`59:154`), `Icon/Route` (`59:159`), `Icon/Clock` (`59:163`), `Icon/Check` (`59:166`), `Icon/Phone` (`59:169`), `Icon/Lock` (`59:173`), `Icon/Eye` (`59:177`), `Icon/Sparkle` (`59:180`).
- Always swap icons via `INSTANCE_SWAP`—never create variant explosions per icon. Note: after swapping `INSTANCE_SWAP` inside a colored Button or Input in Figma, re-verify the nested icon stroke inherits `icon/on-brand`, `text/on-accent`, or `icon/brand`.

### 2. Button (`COMPONENT_SET`, `59:261` — 20 Variants)
- **Axes:** `Style` (`Primary`, `Secondary`, `Glass`, `Accent`, `Ghost`) × `Size` (`Large` 56px, `Medium` 44px) × `State` (`Default`, `Disabled`).
- **Properties:** `Label` (`TEXT`, default `احجز مكانك`), `Show Icon` (`BOOLEAN`), `Icon` (`INSTANCE_SWAP`, default `Icon/ArrowLeft`).
- **RTL Anatomy:** `[Icon 20/18px]` on the **left** + `space/8` gap + `[Label]` on the **right**.
- **Interactive States:**
  - `button-primary`: Figma master uses `bg/brand` (`#3C7ED3`) + `text/on-brand` (`#FFFFFF`) + `Glow/Brand`; for strict WCAG AA `4.5:1` compliance on white text (as codified in the YAML front matter), use `bg/brand-strong` (`#2D66B5`, `5.71:1`), stepping to `blue/700` (`#245192`) on hover and `blue/800` (`#1C3E70`) on active press with `0.97` scale.
  - `button-secondary`: `bg/brand-soft` (`#DCE8F8`) + `text/brand` (`#2D66B5`), no drop shadow.
  - `button-accent`: `bg/accent` (`#F29A0E`) + `text/on-accent` (`#0F2747`) + `Glow/Accent`. Hover shifts to `amber/600` (`#D17E06`). Reserved for high-celebration/urgent moments (Onboarding finish, Start First Ride).
  - `button-glass`: `glass/fill` + `1.25px` `glass/stroke` + `Glass/Default` blur 24px. Use only over maps or ambient orbs.
  - `button-ghost`: Transparent fill + `text/brand`, ideal for secondary dismissals (`استكشف الخطوط الأول`, `نسيت كلمة السر؟`).
  - `button-disabled`: `bg/disabled` + `text/disabled`, shadows removed.

### 3. Input Field (`COMPONENT_SET`, `59:290` — 4 States)
- **Axes:** `State` (`Default`, `Focused`, `Filled`, `Error`).
- **Properties:** `Label` (`TEXT`), `Value` (`TEXT`), `Helper` (`TEXT`), `Show Helper` (`BOOLEAN`), `Icon` (`INSTANCE_SWAP`, default `Icon/Phone`).
- **Anatomy:** Vertical RTL stack (`space/8` gap): right-aligned `Label/M` → `52px` solid `bg/surface` input box (`rounded.md` 14px, `12px 16px` padding, right-aligned `Body/M` value on left, `20px` leading icon on right) → optional `Caption` helper.
- **States:** `Default`/`Filled` use `1px border/default`; `Focused` upgrades to `2px border/brand` + `Elevation/1` + `icon/brand`; `Error` switches fill to `bg/error-soft`, stroke to `1.5px border/error`, and text/icon to `text/error` / `icon/error`. Never apply glass blur to text inputs.

### 4. Status Chip (`COMPONENT_SET`, `59:321` — 10 Variants)
- **Axes:** `Tone` (`Live`, `Success`, `Brand`, `Neutral`, `Error`) × `Surface` (`Soft`, `Glass`).
- **Properties:** `Label` (`TEXT`), `Show Dot` (`BOOLEAN`).
- **Anatomy:** Full pill (`radius/full`), `4px 12px` padding, `Label/S` on left + optional `8×8px` colored status dot on right (RTL start). Use `Surface=Soft` inside cards and `Surface=Glass` (`glass/fill-strong` + `Glass/Default`) when floating directly over maps or 3D illustrations.

### 5. Route Card (`COMPONENT_SET`, `60:197` — 2 Surfaces)
- **Axes:** `Surface` (`Solid` with `bg/surface` + `Elevation/2` for fast scrollable lists; `Glass` with `glass/fill` + `Glass/Default` for floating over the active map).
- **Properties:** `Route Name` (`سيدي جابر ← المنشية`), `Line Info` (`خط 24 · طريق الكورنيش`), `Fare` (`12.50 ج.م`).
- **RTL Anatomy:** Width `368px` (or `FILL`), `20px` padding, `radius/xl` (`28px`). Top row: Fare (`Number/M` `text/brand` + `للراكب` `Caption`) on **left**; Route Title (`Title/L`), Line Info (`Body/S`), and `44×44` `bg/brand-soft` `Icon/Bus` badge on **right**. `1px border/default` divider. Bottom row: walk distance (`180 متر` + `Icon/Pin`) on **left**; nested `Status Chip` instances (`3 أماكن فاضية` + `4 دقايق`) on **right**.

### 6. Floating Glass Bottom Nav (`COMPONENT_SET`, `60:266` — 4 Active Tabs)
- **Axes:** `Active` (`Home`, `Routes`, `Tickets`, `Profile`).
- **Anatomy:** `342 × 68px` floating capsule (`radius/full`, `8px` padding, `glass/fill-strong`, `1.25px glass/stroke`, `Glass/Strong` blur `40px`). Tabs ordered right-to-left: `الرئيسية` → `الخطوط` → `التذاكر` → `حسابي`. Active tab expands into a `bg/brand` pill with `Glow/Brand`, showing `Label/S` + `20px` icon in `text/on-brand` / `icon/on-brand`; inactive tabs render icon-only in `icon/secondary`.

### 7. Auth & Onboarding Flow Patterns (`01. Onboarding & Auth`, `0:1`)
- **Role Selector Cards (Sign Up):** Two equal-width (`165px`) `rounded.lg` (`20px`) cards side-by-side: **راكب (Rider)** on the right, **سواق (Driver)** on the left. Selected card uses `bg/brand-soft`, `2px border/brand`, `Elevation/1`, filled `bg/brand` check circle, and `text/brand` title.
- **Screen Flow (7 Arabic-Only Screens + Auto-Themed Dark Mode):** `01 — Splash` (`68:667`) → `02 — Onboarding 1` (`68:701`) → `03 — Onboarding 2` (`68:745`) → `04 — Onboarding 3` (`68:788`) → `05 — Sign In` (`69:81`) → `06 — Sign Up` (`69:158`) → `07 — Success` (`69:244`). All use `Mobile/StatusBar` (`68:640`) and `Mobile/HomeIndicator` (`68:651`).

---

## Do's and Don'ts

- **Do** design every screen Arabic-only and natively RTL first—place Back (`→`) top-right, forward button arrows (`←`) left of labels, and step 1 progress pills on the right.
- **Don't** apply `letter-spacing` or decorative *kashida* stretching to Arabic text, and don't drop body copy below `15px` or use Marhey for paragraphs or form labels.
- **Do** use Western numerals (`0–9`) consistently for fares (`12.50 ج.م`), ETAs (`4 دقايق`), route numbers (`خط 24`), and phones (`+20 010 1234 5678`), isolating phone numbers in separate LTR nodes so digits never reverse in mixed Arabic strings.
- **Don't** put `#83ABE2` (Sky) as text on light surfaces, `#3C7ED3` as small body text on `#F2F0EF`, or white text on warm Amber (`#F29A0E`)—always pair Amber with Ink Navy (`#0F2747`) and reading text with `text/primary`.
- **Do** reserve `Glass/Default` and `Glass/Strong` for 2–3 large persistent surfaces sitting over colorful ambient orbs or live maps, and always ship the solid `bg/surface` + `Elevation/2` fallback for low-end Flutter Android phones.
- **Don't** place frosted glass over flat `#F2F0EF` backgrounds, inside scrollable list items, or on text input fields.
- **Do** keep all 3D illustrations strictly inside the NQLa 5-color soft-clay style bible (`#3C7ED3`, `#83ABE2`, `#F2F0EF`, `#0F2747`, `#F29A0E`) and reserve them for Splash, Onboarding, Empty States, Success, and Promos.
- **Don't** mix stiff formal Arabic (`يُرجى تسجيل الدخول`) with Egyptian colloquial copy (`أهلاً بيك من تاني`), and never hardcode hex colors instead of semantic Light/Dark tokens (`var(--nq-*)` / `NqColors.*`).
