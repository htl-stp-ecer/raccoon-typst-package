<div align="center">

<img src="https://raw.githubusercontent.com/htl-stp-ecer/.github/main/profile/raccoon-logo.svg" alt="raccoon-slides" width="100"/>

# raccoon-slides

**The Typst presentation theme for RaccoonOS talks.**

Earthy light-mode slides · Cards & badges · Speaker transitions · Data pipelines

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
![Typst](https://img.shields.io/badge/Typst-0.12+-239DAD?logo=typst&logoColor=white)
![Platform](https://img.shields.io/badge/Platform-KIPR%20Wombat-orange)

</div>

---

raccoon-slides is the shared Typst theme for [RaccoonOS](https://github.com/htl-stp-ecer) conference presentations. It provides the full RaccoonOS earthy aesthetic — warm off-white backgrounds, amber accents, and a consistent component library — so every talk looks like it belongs to the same project.

Built for ECER student talks at HTBLuVA St. Pölten, it works for any educational robotics presentation.

---

## What's Inside

| Component | What it does |
|:----------|:-------------|
| **Color palette** | 10 named colors — `ink`, `amber`, `green`, `rust`, `sky`, `berry`, `bg-*`, `dim` |
| **section-title** | Large slide header with amber accent bar and optional subtitle |
| **card / accent-card / bar-card** | Neutral, top-stripe, and left-bar content cards |
| **tag** | Small monospace badge in any theme color |
| **thread** | Italic amber quote box for recurring narrative motifs |
| **item** | Colored ▸ bullet point |
| **slide-footer** | Bottom footer strip with conference label and page number |
| **top-accent / bottom-accent** | Full-bleed 2pt edge bars |
| **raccoon-bg** | Faded raccoon silhouette on the right edge |
| **speaker-slide** | Full speaker-switch slide with raccoon, tag, name, and accent lines |
| **method-row** | Colored left-bar row for method comparison tables |
| **rec-card** | Numbered recommendation card with colored circle |
| **info-row** | Labeled metric row, with optional `bad: true` rust highlight |
| **code-block** | Monospaced code box |
| **pipeline-step / pipeline-arrow** | Vertical data pipeline diagram |

---

## Getting Started

**Fonts required:** [Space Grotesk](https://fonts.google.com/specimen/Space+Grotesk) (body) and [JetBrains Mono](https://www.jetbrains.com/legalnotice/fonts/) (code/labels). TTF files are included in `fonts/`.

**1. Import the package**

```typ
#import "@htl-stp-ecer/raccoon-slides:0.1.0": *
```

Or locally during development:

```typ
#import "path/to/raccoon-typst-package/lib.typ": *
```

**2. Set up the page** (must be in document scope — Typst `set` rules don't propagate out of functions)

```typ
#set page(
  width: 254mm,
  height: 142.9mm,
  margin: (x: 16mm, y: 12mm),
  fill: bg-light,
)
#set text(font: "Space Grotesk", fill: ink, size: 11pt)
```

**3. Compile**

```sh
typst compile --font-path path/to/fonts your-talk.typ output.pdf
```

See [`examples/example.typ`](examples/example.typ) for a complete working deck.

---

## Component Reference

### Colors

```typ
bg-light  bg-card  bg-border  bg-footer   // backgrounds
ink  dim                                   // text
amber  green  rust  sky  berry             // accents
```

### Layout

```typ
#top-accent()                              // full-bleed amber bar at top edge
#bottom-accent(color: rust)               // full-bleed bar at bottom edge, custom color
#slide-footer(3, 17)                      // "3 / 17" page counter + default label
#slide-footer(3, 17, label: "ECER 2026 · My Talk")
#raccoon-bg(size: 100mm)                  // faded raccoon on right (title slides)
#raccoon-bg(size: 80mm, path: "my.svg")  // custom size or asset path
```

### Typography & Badges

```typ
#mono[inline monospace text]
#tag("LABEL")                  // amber badge
#tag("LABEL", color: rust)    // custom color badge
```

### Content

```typ
#section-title("Heading")
#section-title("Heading", subtitle: "Smaller line below")

#thread[Narrative motif — italic amber box.]

#item(color: green)[Bullet point text]
```

### Cards

```typ
#card[Neutral bordered card]
#card(width: 60%)[Narrower card]

#accent-card(color: amber)[Card with colored top stripe]
#bar-card(color: sky)[Card with colored left bar]

#info-row("Sensor", "Description of value")
#info-row("Sensor", "Broken value", bad: true)  // red highlight
```

### Structured Components

```typ
// Method comparison table row
#method-row("Mahony", "Classical complementary filter.", "9", amber)

// Numbered recommendation
#rec-card(1, "Calibrate first", "Just rotate by hand — no equipment needed.", green)

// Data pipeline
#pipeline-step("STM32", "custom driver · 1 kHz", amber)
#pipeline-arrow("SPI 20 MHz · packed structs")
#pipeline-step("Raspberry Pi", "raccoon middleware", sky)

// Monospaced code box
#code-block(width: 60%)[
  mark_heading_reference()
  turn_to_heading(degrees: 90)
]

// Full speaker-switch slide (call after #pagebreak())
#speaker-slide(
  "Hardware & Firmware",
  "Matthias Greil",
  "Getting the sensor to talk · making the numbers trustworthy",
  color: rust,
)
```

---

## Part of RaccoonOS

raccoon-slides is one piece of the full platform:

| Repository | What it is |
|:-----------|:-----------|
| [raccoon-lib](https://github.com/htl-stp-ecer/raccoon-lib) | Core C++ robotics library — motion, odometry, step missions |
| [raccoon-cli](https://github.com/htl-stp-ecer/raccoon-cli) | Dev toolchain — scaffolding, hardware wizard, `raccoon run` |
| [raccoon-example](https://github.com/htl-stp-ecer/raccoon-example) | Reference robot — start here if you're new |
| [documentation](https://raccoon-docs.pages.dev/) | Full platform docs |

---

## License

Copyright (C) 2026 Tobias Madlberger, Matthias Greil  
Licensed under the MIT License — see [LICENSE](LICENSE) for details.
