---
name: "1% Better — Design System"
description: "Clean, minimal, and motivating design system for the 1% Better daily self-improvement mobile app."
---

## Overview

**1% Better** is a mobile self-improvement companion designed to help people build lasting habits and reach their goals through small, consistent daily steps. The interface pairs a calm, airy light-grey canvas with crisp white cards, focused deep-indigo actions, and encouraging soft-green progress indicators.

The visual language is **Clean Modern Minimalism**: generous whitespace, clear typographic hierarchy in **Inter**, 16px rounded card surfaces with soft ambient elevation, and concise, motivating copy that celebrates steady daily momentum without overwhelming the user.

## Colors

The palette anchors on the brand's **Deep Indigo** (`#4F46E5`) for primary actions and focus, paired with **Soft Green** (`#22C55E`) for progress bars, completion rings, and positive momentum. Surfaces sit on a cool **Light Grey** (`#F8FAFC`) canvas with **White** (`#FFFFFF`) elevated cards.

- **Primary (`#4F46E5`)**: Deep indigo reserved for primary CTAs, active navigation states, and key interactive highlights.
- **Soft Green (`#22C55E`)**: Celebrates progress, completed daily steps, and streak momentum. Use `success` (`#006E2F`) when rendering small green text on white or light surfaces to guarantee WCAG AA contrast.
- **Surfaces & Neutrals**: `#F8FAFC` page background (`surface`) paired with `#FFFFFF` cards (`surface-container`) and deep slate-navy ink (`on-surface`, `#0B1C30`) for crisp legibility.

```yaml
colors:
  primary: "#4F46E5"
  on-primary: "#FFFFFF"
  primary-container: "#E2DFFF"
  on-primary-container: "#1D00A5"
  soft-green: "#22C55E"
  on-soft-green: "#002109"
  success: "#006E2F"
  on-success: "#FFFFFF"
  success-container: "#C5FFC9"
  on-success-container: "#003915"
  surface: "#F8FAFC"
  on-surface: "#0B1C30"
  surface-container: "#FFFFFF"
  surface-container-low: "#F1F5F9"
  on-surface-variant: "#38485D"
  outline: "#68788F"
  outline-variant: "#E3E0F4"
  error: "#BA1A1A"
  on-error: "#FFFFFF"
  error-container: "#FFDAD6"
  on-error-container: "#410002"
```

## Typography

**1% Better** uses **Inter** across every role for clean geometric clarity, generous x-height, and crisp tabular numerals on progress percentages and streak counts.

```yaml
typography:
  display-lg:
    fontFamily: "Inter"
    fontSize: 40px
    fontWeight: 700
    lineHeight: 46px
    letterSpacing: -0.75px
  display-lg-mobile:
    fontFamily: "Inter"
    fontSize: 30px
    fontWeight: 700
    lineHeight: 36px
    letterSpacing: -0.5px
  headline-lg:
    fontFamily: "Inter"
    fontSize: 28px
    fontWeight: 700
    lineHeight: 34px
    letterSpacing: -0.4px
  headline-md:
    fontFamily: "Inter"
    fontSize: 22px
    fontWeight: 600
    lineHeight: 28px
    letterSpacing: -0.25px
  title-lg:
    fontFamily: "Inter"
    fontSize: 18px
    fontWeight: 600
    lineHeight: 24px
    letterSpacing: -0.15px
  title-md:
    fontFamily: "Inter"
    fontSize: 16px
    fontWeight: 600
    lineHeight: 22px
    letterSpacing: 0px
  body-lg:
    fontFamily: "Inter"
    fontSize: 16px
    fontWeight: 400
    lineHeight: 24px
    letterSpacing: 0px
  body-md:
    fontFamily: "Inter"
    fontSize: 14px
    fontWeight: 400
    lineHeight: 20px
    letterSpacing: 0px
  label-lg:
    fontFamily: "Inter"
    fontSize: 15px
    fontWeight: 600
    lineHeight: 20px
    letterSpacing: 0px
  label-md:
    fontFamily: "Inter"
    fontSize: 13px
    fontWeight: 500
    lineHeight: 18px
    letterSpacing: 0.1px
  label-sm:
    fontFamily: "Inter"
    fontSize: 11px
    fontWeight: 600
    lineHeight: 14px
    letterSpacing: 0.2px
```

## Layout & Spacing

Mobile-first single-column **Fluid Grid** inside a 390px target viewport with `20px`–`24px` horizontal safe-area margins. Spacing follows a strict 4px/8px base rhythm so cards, buttons, and typography align cleanly without crowding.

- **Page margins**: `24px` (`page-margin`) on onboarding and welcome screens; `16px`–`20px` on dense main tab views.
- **Card & section rhythm**: `16px` (`gutter-md`) between stacked cards and `24px`–`32px` between major vertical sections.
- **Bottom Navigation**: Present only on the 4 main tab screens (**Home**, **Goals**, **Progress**, **Settings**). Omitted on Welcome, Onboarding, and focused task flows.

```yaml
spacing:
  gutter-xs: 4px
  gutter-sm: 8px
  gutter-md: 16px
  gutter-lg: 24px
  gutter-xl: 32px
  section: 48px
  page-margin: 24px
```

## Elevation & Depth

Hierarchy relies on tonal contrast between the `#F8FAFC` background and `#FFFFFF` cards, reinforced by soft, diffused ambient shadows (`0 4px 20px -2px rgba(11, 28, 48, 0.06)`) rather than heavy borders.

- **Cards**: White `surface-container` with `16px` (`rounded-lg`) corners and subtle ambient shadow.
- **Interactive buttons**: Primary buttons use solid `primary` fill with a soft indigo-tinted shadow on hover/press; text links remain flat with clear vertical hit targets (`min-h-[44px]`).

## Shapes

Approachable, modern geometry with `16px` rounded corners on cards and `12px`–`16px` on primary buttons.

```yaml
rounded:
  sm: 4px
  DEFAULT: 8px
  md: 12px
  lg: 16px
  xl: 24px
  full: 9999px
```

## Motion & Micro-interaction

Motion is crisp, encouraging, and never distracting. Interactive taps respond immediately (`100ms`), while screen and card transitions glide smoothly (`220ms`) with a gentle deceleration curve. Respect `prefers-reduced-motion`.

```yaml
motion:
  state-change:
    duration: 100ms
    delay: 0ms
    timingFunction: ease-out
  surface-enter:
    duration: 220ms
    delay: 0ms
    timingFunction: cubic-bezier(0.2, 0, 0, 1)
  surface-exit:
    duration: 150ms
    delay: 0ms
    timingFunction: cubic-bezier(0.3, 0, 1, 1)
```

## Voice & Content Strategy

- **Tone of voice**: Friendly, motivating, and grounded. Encouraging without hype or clichés ("Get 1% better every day", "One small step today").
- **Capitalisation**: Sentence case for titles, subtitles, and list items; concise Title Case or Sentence case on primary buttons ("Get Started").
- **Button & action labels**: Action-oriented and clear ("Get Started", "I already have an account", "Add Goal").
- **Numbers & progress**: Use `tabular-nums` for all percentages, streaks, and day counts (`1%`, `14-day streak`).

## Components

Component implementations live as individual HTML sticker sheet files in
`components/`. Each file contains the canonical, styled HTML components with
`<!-- COMPONENT: name -->` comment markers. Read each file before use.

- **Button** → `@components/button.html` — `button-primary`, `button-icon`, `button-with-icon`
- **Card** → `@components/card.html` — `card-elevated`, `card-action`, `card-interactive`, `card-interactive-2`
- **Tabs** → `@components/tabs.html` — `tabs-horizontal`, `tabs-with-icon`
- **Typography** → `@components/typography.html` — `typography-display`, `typography-body`, `typography-label`
