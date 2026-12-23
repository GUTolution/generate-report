#import "../../lib.typ": *

#let front-cover(report) = page(
  margin: (top: 98.12pt, left: 72pt, right: 72.525pt, bottom: 72pt),
  header: none,
  foreground: page-logos(cover: true),
  header-ascent: 7mm,
)[
  #title-bar(
    [qP2 濕敏腸道菌檢測],
    [qP2 Gut microbiome analysis for Allergy and Eczema],
    height: 48pt,
    size: 13pt,
    pale: true,
  )
  #v(12mm)
  #text(fill: primary, size: 10pt, weight: 600)[報告資料]
  #v(3mm)
  #table(
    columns: (47%, 53%),
    inset: (x: 3mm, y: 3.3mm),
    stroke: rgb("e1e9e9") + 0.5pt,
    fill: (x, y) => if x == 0 { primary-container } else { white },
    text(fill: primary, weight: 600)[樣品編號：],
    [#display(field(field(report, "sample"), "id"))],

    text(fill: primary, weight: 600)[收集日期：],
    [#date(field(field(report, "sample"), "collected_date"))],
  )
  #v(3mm)
  #table(
    columns: (1fr, 1fr),
    inset: (x: 3mm, y: 4mm),
    stroke: rgb("e1e9e9") + 0.5pt,
    [#text(fill: primary, weight: 600)[用戶姓名：] #display(field(
        field(report, "client"),
        "name",
      ))],
    [#text(fill: primary, weight: 600)[出生日期：] #date(field(
        field(report, "client"),
        "date_of_birth",
      ))],

    [#text(fill: primary, weight: 600)[性別：] #display(field(
        field(report, "client"),
        "gender",
      ))],
    [#text(fill: primary, weight: 600)[報告編號：] #display(field(
        field(report, "report"),
        "id",
      ))],
  )
  #v(10mm)
  // Original Canva artwork, cropped without resampling.
  #align(center, image("../../images/canva-dna.png", height: 16mm))
  #v(12mm)
  #line(length: 100%, stroke: primary-light + 0.6pt)
]
