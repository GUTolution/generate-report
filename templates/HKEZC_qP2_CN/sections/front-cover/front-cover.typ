#import "../../lib.typ": *

#let front-cover(report) = page(
  margin: (top: 34.615mm, left: 25.4mm, right: 25.585mm, bottom: 25.4mm),
  header: none,
  foreground: {
    place(top + left, dx: 157.35mm, dy: 10.53mm, image(
      "../../images/canva-gutolution-logo.png",
      width: 16.93mm,
    ))
    place(top + left, dx: 175.34mm, dy: 10.53mm, image(
      "../../images/canva-hkezc-cover-logo.png",
      width: 16.93mm,
    ))
  },
  header-ascent: 7mm,
)[
  #title-bar(
    [qP2 濕敏腸道菌檢測],
    [qP2 Gut microbiome analysis for Allergy and Eczema],
    height: 16.933mm,
    size: 13pt,
    pale: true,
  )
  #v(12mm)
  #show strong: set text(fill: primary, weight: 600)
  #block(stroke: (left: primary + 1.5pt), inset: (left: 2mm))[*報告資料*]
  #v(3mm)
  #table(
    columns: (47%, 53%),
    inset: (x: 3mm, y: 4.5mm),
    stroke: rgb("e1e9e9") + 0.5pt,
    fill: (x, y) => if x == 0 { primary-container } else { white },
    [*樣品編號：*], [#display(report.sample.id)],

    [*收集日期：*], [#date(report.sample.collected_date)],
  )
  #v(3mm)
  #table(
    columns: (1fr, 1fr),
    inset: (x: 3mm, y: 4mm),
    stroke: rgb("e1e9e9") + 0.5pt,
    [*用戶姓名：* #display(report.client.name)],
    [*出生日期：* #date(report.client.date_of_birth)],

    [*性別：* #display(report.client.gender)],
    [*報告編號：* #display(report.report.id)],
  )
  #v(10mm)
  // Original Canva artwork, cropped without resampling.
  #align(center, image("../../images/canva-dna.png", height: 16mm))
  #v(12mm)
  #line(
    length: 100%,
    stroke: gradient.linear(primary, white, angle: 0deg) + 1.5pt,
  )
]
