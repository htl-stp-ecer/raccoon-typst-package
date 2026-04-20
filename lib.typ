// ═══════════════════════════════════════════════════════════
// raccoon-slides — RaccoonOS Presentation Theme for Typst
// https://github.com/htl-stp-ecer/raccoon-typst-package
// ═══════════════════════════════════════════════════════════
//
// Usage:
//   #import "@htl-stp-ecer/raccoon-slides:0.1.0": *
//
//   #set page(width: 254mm, height: 142.9mm,
//             margin: (x: 16mm, y: 12mm), fill: bg-light)
//   #set text(font: "Space Grotesk", fill: ink, size: 11pt)
//
// Note: set page / set text must stay in your document scope —
// Typst set rules do not propagate out of functions.

// ─── Color Palette ──────────────────────────────────────────
#let bg-light  = rgb("#FAFAF7")
#let bg-card   = rgb("#F0EDE8")
#let bg-border = rgb("#DDD8D0")
#let bg-footer = rgb("#EDEAE4")
#let ink       = rgb("#2A2421")
#let dim       = rgb("#6B6259")
#let green     = rgb("#4A7A2E")
#let amber     = rgb("#C48A20")
#let rust      = rgb("#BA643C")
#let sky       = rgb("#4A7FA0")
#let berry     = rgb("#7A4060")

// ─── Typography ──────────────────────────────────────────────
#let mono(body) = text(font: "JetBrains Mono", body)

// ─── Tag / Badge ─────────────────────────────────────────────
#let tag(label, color: amber) = box(
  fill: color.transparentize(85%),
  radius: 3pt,
  inset: (x: 6pt, y: 3pt),
  text(font: "JetBrains Mono", size: 6pt, fill: color, weight: "bold", upper(label))
)

// ─── Section Title ───────────────────────────────────────────
#let section-title(title, subtitle: none) = stack(
  dir: ltr,
  spacing: 8pt,
  pad(bottom: 5pt, box(width: 4pt, height: 19pt, fill: amber, radius: 1.5pt)),
  {
    text(size: 24pt, weight: "bold", title)
    if subtitle != none {
      v(3pt)
      text(size: 10pt, fill: dim, subtitle)
    }
  }
)

// ─── Cards ───────────────────────────────────────────────────
#let card(width: 100%, body) = box(
  width: width,
  fill: bg-card,
  radius: 6pt,
  stroke: 0.5pt + bg-border,
  inset: 14pt,
  body,
)

// Top color-stripe card
#let accent-card(width: 100%, color: green, body) = box(
  width: width,
  fill: bg-card,
  radius: 6pt,
  clip: true,
  {
    box(width: 100%, height: 3pt, fill: color)
    pad(x: 14pt, y: 10pt, body)
  }
)

// Left color-bar card
#let bar-card(width: 100%, color: green, body) = box(
  width: width,
  fill: bg-card,
  radius: 5pt,
  stroke: 0.5pt + bg-border,
  inset: 0pt,
  clip: true,
  grid(
    columns: (4pt, 1fr),
    box(width: 4pt, fill: color),
    pad(x: 12pt, y: 8pt, body),
  )
)

// ─── Narrative Thread ────────────────────────────────────────
#let thread(body) = box(
  fill: amber.transparentize(90%),
  radius: 4pt,
  inset: (x: 10pt, y: 6pt),
  stroke: 0.5pt + amber.transparentize(60%),
  text(size: 10pt, fill: amber, weight: "bold", style: "italic", body)
)

// ─── Bullet Item ─────────────────────────────────────────────
#let item(color: amber, body) = {
  grid(
    columns: (auto, 1fr),
    column-gutter: 8pt,
    align: top,
    text(fill: color, size: 8pt)[▸],
    text(size: 10.5pt, body),
  )
  v(6pt)
}

// ─── Footer ──────────────────────────────────────────────────
#let slide-footer(num, total, label: "ECER 2026  ·  Student Talk  ·  IMU Calibration") = place(
  bottom + left,
  dx: -16mm, dy: 12mm,
  box(
    width: 254mm,
    height: 14mm,
    fill: bg-footer,
    inset: (x: 18mm, bottom: 6mm),
    grid(
      columns: (1fr, auto),
      align: (left + horizon, right + horizon),
      text(font: "JetBrains Mono", size: 8.5pt, fill: dim, tracking: 0.3pt, label),
      text(font: "JetBrains Mono", size: 8.5pt, fill: ink.transparentize(50%))[#num / #total],
    )
  )
)

// ─── Accent Lines (full-bleed) ───────────────────────────────
#let top-accent(color: amber) = place(
  top + left, dx: -16mm, dy: -12mm,
  box(width: 254mm, height: 2pt, fill: color)
)
#let bottom-accent(color: amber) = place(
  bottom + left, dx: -16mm, dy: 12mm,
  box(width: 254mm, height: 2pt, fill: color)
)

// ─── Raccoon Background ──────────────────────────────────────
// Faded raccoon silhouette positioned on the right edge.
// Requires raccoon_optimized.svg in the same directory or pass a custom path.
#let raccoon-bg(size: 100mm, fade-color: bg-light, path: "raccoon_optimized.svg") = {
  place(right + horizon, dx: 10mm,
    box(width: size, height: size * 1.1,
      image(path, width: size, fit: "contain"),
    )
  )
  place(right + horizon, dx: 10mm,
    box(width: size, height: size * 1.1,
      fill: gradient.linear(fade-color, fade-color.transparentize(100%), angle: 0deg, relative: "parent"),
    )
  )
}

// ─── Labeled Info Row ────────────────────────────────────────
#let info-row(label, value, bad: false) = {
  box(
    width: 100%,
    fill: bg-card,
    radius: 6pt,
    stroke: 0.5pt + bg-border,
    inset: (x: 12pt, y: 7pt),
    {
      text(font: "JetBrains Mono", size: 6pt, fill: dim, weight: "bold", upper(label))
      v(3pt)
      text(size: 11pt, weight: "bold", fill: if bad { rust } else { ink }, value)
    }
  )
  v(4pt)
}

// ─── Method Row ──────────────────────────────────────────────
#let method-row(name, desc, axes, color) = {
  box(
    width: 100%,
    fill: bg-card,
    radius: 5pt,
    stroke: 0.5pt + bg-border,
    inset: 0pt,
    clip: true,
    grid(
      columns: (4pt, auto, 1fr, auto),
      align: (left, left + horizon, left + horizon, right + horizon),
      box(width: 4pt, height: 36pt, fill: color),
      pad(x: 10pt, text(size: 11pt, weight: "bold", fill: color, name)),
      pad(x: 6pt, y: 8pt, text(size: 9.5pt, desc)),
      pad(right: 12pt, tag(axes + "-axis", color: color)),
    )
  )
  v(4pt)
}

// ─── Numbered Recommendation Card ────────────────────────────
#let rec-card(num, title, body-text, color) = {
  box(
    width: 100%,
    fill: bg-card,
    radius: 6pt,
    stroke: 0.5pt + bg-border,
    inset: 0pt,
    clip: true,
    grid(
      columns: (4pt, 28pt, 1fr),
      align: (left, center + horizon, left + horizon),
      box(width: 4pt, height: 48pt, fill: color),
      box(
        width: 20pt, height: 20pt,
        fill: color.transparentize(85%),
        radius: 50%,
        align(center + horizon, text(size: 10pt, weight: "bold", fill: color, str(num)))
      ),
      pad(x: 8pt, y: 7pt, {
        text(size: 10.5pt, weight: "bold", title)
        v(2pt)
        text(size: 8.5pt, fill: dim, body-text)
      }),
    )
  )
  v(4pt)
}

// ─── Speaker Switch Slide ────────────────────────────────────
#let speaker-slide(title, name, subtitle, color: rust, raccoon-path: "raccoon_optimized.svg") = {
  raccoon-bg(size: 80mm, path: raccoon-path)
  v(28mm)
  tag("Speaker Switch", color: color)
  v(6mm)
  text(size: 32pt, weight: "bold", title)
  v(4pt)
  text(font: "JetBrains Mono", size: 14pt, fill: amber, name)
  v(10mm)
  box(width: 50mm, height: 1pt, fill: amber.transparentize(60%))
  v(4mm)
  text(size: 9pt, fill: dim, subtitle)
  top-accent(color: color)
  bottom-accent(color: color)
}

// ─── Code Block ──────────────────────────────────────────────
#let code-block(width: 60%, body) = box(
  width: width,
  fill: bg-card,
  radius: 6pt,
  stroke: 0.5pt + bg-border,
  inset: 12pt,
  {
    set text(font: "JetBrains Mono", size: 9pt)
    body
  }
)

// ─── Data Pipeline ───────────────────────────────────────────
#let pipeline-step(label, sub, color) = {
  text(size: 10.5pt, weight: "bold", fill: color, label)
  linebreak()
  text(size: 8.5pt, fill: dim, sub)
}

#let pipeline-arrow(proto) = {
  v(5pt)
  text(fill: dim, size: 10pt)[↓] + h(5pt) + text(font: "JetBrains Mono", size: 7pt, fill: dim, proto)
  v(5pt)
}
