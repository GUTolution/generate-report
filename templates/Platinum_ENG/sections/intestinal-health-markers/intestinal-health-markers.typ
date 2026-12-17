#import "../../lib.typ": *

#let marker-functions = json("marker-functions.json")
#let marker-clinical-utility = json("marker-clinical-utility.json")

#let intestinal-health-markers(report) = page(
  background: standard-page-background(
    section-header: [Intestinal Health Markers],
  ),
  footer: text(
    size: 8pt,
  )[\*Retesting timelines may vary depending on intervention type, clinical presentation, and individual response. Times for reference only],
)[
  #platinum-table(
    left-align-cols: (1, 2),
    tnum-cols: (3, 4),
    small-font-cols: (2,),
    columns: (5%, 18%, 35%, 15%, 15%, 13%),
    table.header(
      [No.],
      align(left)[Marker],
      align(left)[Function],
      [Result],
      [Reference],
      [Re-test Interval\*],
    ),
    ..for (i, (marker, function)) in report.intestinal_health_markers.zip(marker-functions).enumerate() {
      (
        [#(i + 1)],
        [#marker.name],
        [#function],
        pad(x: 0.5em, text(fill: rank-to-color(
          marker.result.rank,
        ))[*#numfmt(marker.result.value, e-notation: false) #marker.unit*]),
        [#rangefmt(marker.logic_operator, e-notation: false) #marker.unit],
        [#rank-to-retest-interval(marker.result.rank)],
      )
    },
  )

  #let marker-utility = (
    report
      .intestinal_health_markers
      .zip(marker-clinical-utility)
      .enumerate()
      .filter(((i, (marker, _))) => marker.result.rank >= 2)
  )

  #table(
    stroke: none,
    columns: (1fr, 1fr),
    fill: (x, y) => if y * 2 + x < marker-utility.len() { primary-container },
    inset: 8pt,
    gutter: 6pt,
    ..for (i, (marker, utility)) in marker-utility {
      (
        [
          #set par(leading: 5pt, spacing: 7pt)
          *#marker.name*

          #text(8pt, utility)
        ],
      )
    }
  )
]
