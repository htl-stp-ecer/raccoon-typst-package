# raccoon-slides

A Typst presentation theme for [RaccoonOS](https://github.com/htl-stp-ecer) — earthy light-mode slides built for educational robotics talks at HTBLuVA St. Pölten.

![Color palette: warm off-white background, amber accents, earthy greens and blues](raccoon_optimized.svg)

## Fonts

The theme uses two fonts. Install them or pass `--font-path fonts/` when compiling:

| Font | Use |
|---|---|
| [Space Grotesk](https://fonts.google.com/specimen/Space+Grotesk) | Body text |
| [JetBrains Mono](https://www.jetbrains.com/legalnotice/fonts/) | Code, labels, monospace |

TTF files are included in `fonts/` for convenience.

## Usage

```typ
#import "@htl-stp-ecer/raccoon-slides:0.1.0": *

// set rules must be in your document scope — not inside a function
#set page(
  width: 254mm,
  height: 142.9mm,
  margin: (x: 16mm, y: 12mm),
  fill: bg-light,
)
#set text(font: "Space Grotesk", fill: ink, size: 11pt)
```

Compile with:

```sh
typst compile --font-path path/to/fonts your-talk.typ output.pdf
```

See [`examples/example.typ`](examples/example.typ) for a full working slide deck.

## Components

### Colors

| Variable | Hex | Use |
|---|---|---|
| `bg-light` | `#FAFAF7` | Page background |
| `bg-card` | `#F0EDE8` | Card fill |
| `bg-border` | `#DDD8D0` | Card stroke |
| `ink` | `#2A2421` | Body text |
| `dim` | `#6B6259` | Secondary text |
| `amber` | `#C48A20` | Primary accent |
| `green` | `#4A7A2E` | Positive / success |
| `rust` | `#BA643C` | Warning / hardware |
| `sky` | `#4A7FA0` | Info / secondary |
| `berry` | `#7A4060` | Extra accent |

### Layout helpers

```typ
#top-accent()                  // full-bleed 2pt bar at top edge
#bottom-accent(color: rust)    // full-bleed 2pt bar at bottom edge
#slide-footer(3, 17)           // page number footer
#slide-footer(3, 17, label: "My Conference · My Talk")
#raccoon-bg(size: 100mm)       // faded raccoon silhouette on right
```

### Content components

```typ
#section-title("Heading", subtitle: "Optional subtitle")
#tag("LABEL")
#tag("LABEL", color: rust)
#thread[Recurring narrative motif in italic amber.]
#item(color: green)[Bullet point text]
#mono[Monospace inline text]
```

### Cards

```typ
#card[Neutral card with border]
#card(width: 60%)[Narrower card]
#accent-card(color: amber)[Card with colored top stripe]
#bar-card(color: sky)[Card with colored left bar]
#info-row("Sensor", "Value or description")
#info-row("Sensor", "Broken value", bad: true)
```

### Structured slides

```typ
// Numbered recommendation list
#rec-card(1, "Title", "Explanation text.", green)

// Method comparison row
#method-row("Mahony", "Classical complementary filter", "9", amber)

// Data pipeline diagram
#pipeline-step("STM32", "custom driver · 1 kHz", amber)
#pipeline-arrow("SPI 20 MHz")
#pipeline-step("Raspberry Pi", "middleware", sky)

// Code block
#code-block(width: 60%)[
  mark_heading_reference()
  turn_to_heading(degrees: 90)
]

// Speaker switch slide (full slide, call after #pagebreak())
#speaker-slide(
  "Hardware & Firmware",
  "Matthias Greil",
  "Getting the sensor to talk · making the numbers trustworthy",
  color: rust,
)
```

## License

MIT — see [LICENSE](LICENSE).

Raccoon SVG artwork by the RaccoonOS team, HTBLuVA St. Pölten.
