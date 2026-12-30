#import "../../lib.typ": *

#let front-cover(report) = page(
  margin: (top: 34.615mm, left: 25.4mm, right: 25.585mm, bottom: 25.4mm),
  header: align(right, grid(
    columns: (16.93mm, 16.93mm),
    column-gutter: 1.06mm,
    image("../../images/canva-gutolution-logo.png", width: 16.93mm),
    image("../../images/canva-hkezc-cover-logo.png", width: 16.93mm),
  )),
  header-ascent: 7mm,
)[
  #show heading.where(level: 1): it => block(
    width: 100%,
    height: 16.933mm,
    fill: primary,
    stroke: table-heading + 3pt,
    inset: (x: 4pt, y: 0pt),
    above: 0pt,
    below: 16pt,
    align(horizon, text(fill: white, size: 13pt, weight: 650, it.body)),
  )
  #heading(
    level: 1,
    numbering: none,
  )[qP2 濕敏腸道菌檢測 \ qP2 Gut microbiome analysis for Allergy and Eczema]
  #v(12mm)
  #show strong: set text(fill: primary, weight: 600)
  #box(baseline: 1.5pt, height: 1em, width: 2pt, fill: primary, radius: 50%) #h(0.5em) *報告資料*
  #v(3mm)
  #block(radius: 2mm, clip: true, stroke: primary.lighten(85%) + 0.5pt)[
    #table(
      columns: (47%, 53%),
      inset: (x: 3mm, y: 4.5mm),
      stroke: (x, y) => (
        left: if x > 0 { primary.lighten(85%) + 0.5pt },
        top: if y > 0 { primary.lighten(85%) + 0.5pt },
      ),
      fill: (x, y) => if x == 0 { primary-container } else { white },
      [*樣品編號：*], [#report.sample.id],

      [*收集日期：*],
      [#to-date(report.sample.collected_date).display(date-format)],
    )
  ]
  #v(3mm)
  #block(radius: 2mm, clip: true, stroke: primary.lighten(85%) + 0.5pt)[
    #table(
      columns: (1fr, 1fr),
      inset: (x: 3mm, y: 4mm),
      stroke: (x, y) => (
        left: if x > 0 { primary.lighten(85%) + 0.5pt },
        top: if y > 0 { primary.lighten(85%) + 0.5pt },
      ),
      [*用戶姓名：* #report.client.name],
      [*出生日期：* #to-date(report.client.date_of_birth).display(date-format)],

      [*性別：* #report.client.gender], [*報告編號：* #report.report.id],
    )
  ]
  #v(10mm)
  #align(center, image("../../images/canva-dna.png", height: 19mm))
  #v(12mm)
  #line(
    length: 100%,
    stroke: gradient.linear(primary, white, angle: 0deg) + 1.5pt,
  )
]
