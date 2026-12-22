#import "../../lib.typ": *

#let front-cover(report) = page(
  margin: (top: 40mm, x: 25mm, bottom: 18mm),
  header: align(right, logos(height: 13mm)), header-ascent: 12mm,
)[
  #title-bar([qP2 濕敏腸道菌檢測], [qP2 Gut microbiome analysis for Allergy and Eczema])
  #v(12mm)
  #text(fill: primary, size: 10pt, weight: 600)[檢測報告]
  #v(3mm)
  #table(
    columns: (47%, 53%), inset: (x: 3mm, y: 3.3mm), stroke: rgb("e1e9e9") + 0.5pt,
    fill: (x, y) => if x == 0 { primary-container } else { white },
    text(fill: primary, weight: 600)[樣品編號：], [#display(field(field(report, "sample"), "id"))],
    text(fill: primary, weight: 600)[收集日期：], [#date(field(field(report, "sample"), "collected_date"))],
    text(fill: primary, weight: 600)[樣品質量等級（A/B/C/NA）：], [#display(field(field(report, "sample"), "quality_grade"))],
    text(fill: primary, weight: 600)[樣品總質量（µg）：], [#display(field(field(report, "sample"), "total_mass_ug"))],
    text(fill: primary, weight: 600)[樣品濃度檢測方法：], [Qubit 螢光定量儀],
    text(fill: primary, weight: 600)[樣品完整性檢測方法：], [瓊脂糖凝膠電泳技術],
  )
  #v(3mm)
  #table(
    columns: (47%, 53%), inset: (x: 3mm, y: 2.6mm), stroke: rgb("e1e9e9") + 0.5pt,
    fill: (x, y) => if x == 0 { primary-container } else { white },
    text(fill: primary, weight: 600)[用戶編號：], [#display(field(field(report, "client"), "id"))],
    text(fill: primary, weight: 600)[出生日期：], [#date(field(field(report, "client"), "date_of_birth"))],
    text(fill: primary, weight: 600)[性別：], [#display(field(field(report, "client"), "gender"))],
    text(fill: primary, weight: 600)[報告編號：], [#display(field(field(report, "report"), "id"))],
  )
  #v(10mm)
  #align(center, image("../../images/dna.svg", height: 16mm))
  #v(12mm)
  #line(length: 100%, stroke: primary-light + 0.6pt)
]
