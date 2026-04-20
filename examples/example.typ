// Example presentation using raccoon-slides
// Compile: typst compile --font-path ../fonts example.typ example.pdf

#import "../lib.typ": *

#set page(
  width: 254mm,
  height: 142.9mm,
  margin: (x: 16mm, y: 12mm),
  fill: bg-light,
)
#set text(font: "Space Grotesk", fill: ink, size: 11pt)


// ── Title Slide ──────────────────────────────────────────────
#raccoon-bg(size: 100mm, path: "../raccoon_optimized.svg")

#v(14mm)
#text(size: 38pt, weight: "bold", tracking: 1pt)[Your Talk Title]
#v(4pt)
#text(font: "JetBrains Mono", size: 13pt, fill: amber)[Subtitle or project name]

#v(12mm)
#box(width: 60mm, height: 1pt, fill: amber.transparentize(60%))
#v(4mm)
#text(size: 9pt, fill: dim)[Author One  ·  Author Two]
#v(3mm)
#text(size: 7.5pt, fill: dim.transparentize(30%))[HTBLuVA St. Pölten  ·  Austria  ·  ECER 2026]

#top-accent()
#bottom-accent()


// ── Content Slide ────────────────────────────────────────────
#pagebreak()

#section-title("The Problem", subtitle: "You've all been here.")
#slide-footer(2, 5, label: "ECER 2026  ·  Your Talk")

#v(6mm)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 16pt,

  {
    item(color: amber)[Your robot drifts. You don't know why.]
    item(color: amber)[A gyroscope bias of 0.5 °/s means *30° error* per minute.]
    item(color: amber)[In a 2-minute match, that's game over.]

    v(6mm)
    thread[The sensor lies. Can we make it tell the truth?]
  },

  {
    info-row("Gyroscope", "Randomly configured on every reboot", bad: true)
    info-row("Accelerometer", "Integer values only — loses precision", bad: true)
    info-row("Magnetometer", "No output at all — broken", bad: true)
  }
)


// ── Speaker Switch ───────────────────────────────────────────
#pagebreak()
#speaker-slide(
  "Hardware & Firmware",
  "Author Two",
  "Getting the sensor to talk · making the numbers trustworthy",
  color: rust,
  raccoon-path: "../raccoon_optimized.svg",
)


// ── Methods Slide ────────────────────────────────────────────
#pagebreak()

#section-title("The Contestants", subtitle: "Four approaches — which one wins?")
#slide-footer(4, 5, label: "ECER 2026  ·  Your Talk")

#v(6mm)

#method-row("DMP",    "Built into the chip. Hardware fusion at 200 Hz.",     "6", green)
#method-row("Mahony", "Classical complementary filter running in software.",  "9", amber)
#method-row("Raw Gyro", "Integrate and hope for the best.",                  "3", rust)
#method-row("Kalman",   "Full probabilistic filter — highest complexity.",   "9", sky)


// ── Recommendations ──────────────────────────────────────────
#pagebreak()

#section-title("What Should You Do?", subtitle: "Practical takeaways")
#slide-footer(5, 5, label: "ECER 2026  ·  Your Talk")

#v(4mm)

#rec-card(1, "Calibrate your sensors",
  "Just rotate by hand — no special equipment needed.", green)
#rec-card(2, "Use hardware fusion during motion",
  "200 Hz on-chip processing tracks fast movement best.", amber)
#rec-card(3, "Use 9-axis filter when stationary",
  "Absolute magnetic heading gives 150× less drift.", sky)
#rec-card(4, "Never trust the defaults",
  "Out-of-the-box IMU data is wrong. Calibration makes the difference.", rust)
