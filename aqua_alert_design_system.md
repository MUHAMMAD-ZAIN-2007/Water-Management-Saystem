---
name: "Aqua Alert — HydroTelemetry"
description: "A precision IoT water monitoring design system combining deep dark-navy navigation, luminous ice-white surfaces, and crisp ocean-blue and cyan telemetry accents."
---

## Overview

Aqua Alert — HydroTelemetry is built for commercial facility managers, municipal water operators, and industrial engineers who monitor tank capacities, flow telemetry, and water quality in real time. The interface evokes calm operational authority: a deep navy command rail anchors the workspace, while translucent glassmorphic cards and crisp ice-white surfaces keep live tank levels, quality metrics, and threshold alerts immediately scannable across desktop, tablet, and mobile viewports.

## Colors

The palette pairs a deep ocean-blue primary (`#004E9F` / `#0066CC`) with crisp cyan telemetry accents (`#00687A` / `#57DFFE`) and a dark navy navigation rail (`#0B192C`) over luminous ice-white surfaces (`#F9F9FF` / `#FFFFFF`). Semantic status colors (`success`, `warning`, `error`) are reserved strictly for tank level states, sensor health, and alert severity—never used decoratively.

- **Primary & Primary Container:** Drives active controls, primary actions, and normal water level fills.
- **Secondary & Cyan Glow:** Highlights live telemetry streams, flow indicators, and secondary data series.
- **Navy Sidebar:** Anchors persistent navigation in a high-contrast dark navy frame.
- **Status Tokens (`success`, `warning`, `error`):** Encode Normal, High/Low Warning, and Critical/Overflow/Leakage states.

```yaml
colors:
  navy-sidebar: "#0B192C"
  on-navy-sidebar: "#EBF1FF"
  navy-sidebar-surface: "#152843"
  cyan-accent: "#06B6D4"
  success: "#047857"
  on-success: "#FFFFFF"
  success-container: "#D1FAE5"
  on-success-container: "#064E3B"
  warning: "#B45309"
  on-warning: "#FFFFFF"
  warning-container: "#FEF3C7"
  on-warning-container: "#78350F"
  light:
    primary: "#004E9F"
    on-primary: "#FFFFFF"
    primary-container: "#0066CC"
    on-primary-container: "#DFE8FF"
    secondary: "#00687A"
    on-secondary: "#FFFFFF"
    secondary-container: "#57DFFE"
    on-secondary-container: "#006172"
    tertiary: "#883700"
    on-tertiary: "#FFFFFF"
    tertiary-container: "#AF4900"
    on-tertiary-container: "#FFE3D6"
    error: "#BA1A1A"
    on-error: "#FFFFFF"
    error-container: "#FFDAD6"
    on-error-container: "#93000A"
    background: "#F4F8FC"
    on-background: "#0E1C2F"
    surface: "#F4F8FC"
    surface-dim: "#CDDBF5"
    surface-bright: "#FFFFFF"
    surface-container-lowest: "#FFFFFF"
    surface-container-low: "#EDF3FA"
    surface-container: "#E3ECF7"
    surface-container-high: "#D6E3FE"
    surface-container-highest: "#C7D8FA"
    on-surface: "#0E1C2F"
    surface-variant: "#DEE2F1"
    on-surface-variant: "#414753"
    outline: "#727784"
    outline-variant: "#C1C6D5"
    inverse-surface: "#243145"
    inverse-on-surface: "#EBF1FF"
    inverse-primary: "#AAC7FF"
  dark:
    primary: "#AAC7FF"
    on-primary: "#002F65"
    primary-container: "#0066CC"
    on-primary-container: "#DFE8FF"
    secondary: "#4CD7F6"
    on-secondary: "#003640"
    secondary-container: "#03B5D3"
    on-secondary-container: "#00424E"
    tertiary: "#FFB692"
    on-tertiary: "#562000"
    tertiary-container: "#AF4900"
    on-tertiary-container: "#FFE3D6"
    error: "#FFB4AB"
    on-error: "#690005"
    error-container: "#93000A"
    on-error-container: "#FFDAD6"
    background: "#061426"
    on-background: "#D6E3FE"
    surface: "#061426"
    surface-dim: "#061426"
    surface-bright: "#2D3A4E"
    surface-container-lowest: "#020E21"
    surface-container-low: "#0E1C2F"
    surface-container: "#132033"
    surface-container-high: "#1D2A3E"
    surface-container-highest: "#28354A"
    on-surface: "#D6E3FE"
    surface-variant: "#414753"
    on-surface-variant: "#C1C6D5"
    outline: "#8B919E"
    outline-variant: "#414753"
    inverse-surface: "#D6E3FE"
    inverse-on-surface: "#243145"
    inverse-primary: "#005CBA"
```

## Typography

**Wix Madefor Display** gives headings and KPI figures geometric precision, **Radio Canada Big** keeps tables, alerts, and settings forms effortlessly legible, and **Source Code Pro** renders device IDs, timestamps, and sensor telemetry with tabular alignment. Every numeric metric and timestamp uses `tabular-nums`.

```yaml
typography:
  display-lg:
    fontFamily: "Wix Madefor Display"
    fontSize: 40px
    fontWeight: 700
    lineHeight: 48px
    letterSpacing: -0.5px
  display-lg-mobile:
    fontFamily: "Wix Madefor Display"
    fontSize: 28px
    fontWeight: 700
    lineHeight: 34px
    letterSpacing: -0.25px
  headline-lg:
    fontFamily: "Wix Madefor Display"
    fontSize: 28px
    fontWeight: 700
    lineHeight: 34px
    letterSpacing: -0.25px
  headline-md:
    fontFamily: "Wix Madefor Display"
    fontSize: 22px
    fontWeight: 600
    lineHeight: 28px
    letterSpacing: -0.15px
  title-lg:
    fontFamily: "Wix Madefor Display"
    fontSize: 18px
    fontWeight: 600
    lineHeight: 24px
    letterSpacing: 0px
  title-md:
    fontFamily: "Radio Canada Big"
    fontSize: 15px
    fontWeight: 600
    lineHeight: 22px
    letterSpacing: 0px
  body-lg:
    fontFamily: "Radio Canada Big"
    fontSize: 15px
    fontWeight: 400
    lineHeight: 22px
    letterSpacing: 0px
  body-md:
    fontFamily: "Radio Canada Big"
    fontSize: 14px
    fontWeight: 400
    lineHeight: 20px
    letterSpacing: 0px
  label-lg:
    fontFamily: "Radio Canada Big"
    fontSize: 13px
    fontWeight: 600
    lineHeight: 18px
    letterSpacing: 0.1px
  label-sm:
    fontFamily: "Radio Canada Big"
    fontSize: 12px
    fontWeight: 600
    lineHeight: 16px
    letterSpacing: 0.3px
  mono-md:
    fontFamily: "Source Code Pro"
    fontSize: 13px
    fontWeight: 500
    lineHeight: 18px
    letterSpacing: 0px
```

## Layout & Spacing

The desktop shell pairs a fixed-width `260px` dark navy sidebar (`min-h-screen`) with a fluid 12-column main workspace (`max-w-[1440px]`). On tablet and mobile viewports (`< lg`), the sidebar collapses behind a clean header drawer toggle, multi-column KPI and chart grids stack to 1 or 2 columns, and generous `24px` (`gutter-lg`) page padding keeps touch targets comfortable.

```yaml
spacing:
  gutter-xs: 4px
  gutter-sm: 8px
  gutter-md: 16px
  gutter-lg: 24px
  gutter-xl: 32px
  section: 40px
  page-margin: 24px
```

## Elevation & Depth

Surfaces layer outward using subtle tonal shifts and frosted glassmorphism (`backdrop-blur-md` with translucent white `bg-light-surface-container-lowest/85` over subtle sky-tinted canvas gradients) paired with crisp `1px` `outline-variant/60` borders and soft ambient ocean-tinted shadows. Never pair heavy drop shadows with thick borders.

## Shapes

Cards and telemetry panels use generous `16px` (`rounded-lg`) corners, nested inner containers step down to `12px` (`rounded-md`), interactive buttons and inputs use `10px`–`12px` (`rounded-DEFAULT` / `rounded-md`), and status badges and tank indicators use pill radii (`rounded-full`).

```yaml
rounded:
  sm: 6px
  DEFAULT: 10px
  md: 12px
  lg: 16px
  xl: 24px
  full: 9999px
```

## Motion & Micro-interaction

Interactions feel fluid and responsive, echoing water physics without distracting from live telemetry. Button and card hovers resolve in `150ms`, drawer and modal transitions decelerate over `240ms`, and animated tank water waves loop smoothly with CSS `transform` only while honoring `prefers-reduced-motion`.

```yaml
motion:
  state-change:
    duration: 150ms
    delay: 0ms
    timingFunction: ease-out
  surface-enter:
    duration: 240ms
    delay: 0ms
    timingFunction: cubic-bezier(0.2, 0, 0, 1)
  surface-exit:
    duration: 160ms
    delay: 0ms
    timingFunction: cubic-bezier(0.3, 0, 1, 1)
```

## Voice & Content Strategy

- **Tone of voice:** Clear, technical, and reassuring—stating exact measurements and actionable status without fluff (e.g., "Tank B-02 at 88% — Approaching high threshold" rather than "Oops! Water is getting high").
- **Capitalisation:** Sentence case for all headings, labels, navigation items, and buttons; uppercase reserved solely for compact 11px telemetry tags or device IDs.
- **Terminology:** Use "Tank", "Sensor Node", "Flow Rate", "Threshold", and "Alert" consistently across every screen.
- **Button and action labels:** Verb-first action labels (`Add Device`, `Export Report`, `Acknowledge Alert`, `Save Thresholds`).
- **Numbers, dates, and units:** Use `L` (Liters) or `m³` for volume, `°C` for temperature, `pH` and `ppm` (TDS) for water quality, and ISO-clear timestamps (`Dec 24, 11:42 AM` or `2s ago`).

## Components

Component implementations live as individual HTML sticker sheet files in
`components/`. Each file contains the canonical, styled HTML components with
`<!-- COMPONENT: name -->` comment markers. Read each file before use.

- **Badge** → `@components/badge.html` — `badge-numeric`, `badge-dot`
- **Button** → `@components/button.html` — `button-primary`, `button-icon`, `button-with-icon`
- **Card** → `@components/card.html` — `card-elevated`, `card-action`, `card-interactive`, `card-interactive-2`
- **Input Field** → `@components/input-field.html` — `input-field-text`, `input-field-icon`
- **Table** → `@components/table.html` — `table-standard`, `table-interactive`, `table-selectable`
