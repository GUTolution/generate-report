// Shared styles for the qP2 report.
#let translations = yaml("i18n.yaml")
#let organism-zh(name) = translations.at(name).zh_HK
#let primary = rgb("45818e")
#let primary-container = rgb("f1f7f7")
#let card-heading = rgb("dfe3e9")
#let table-heading = primary.lighten(75%)
#let body-muted = black.lighten(26%)
#let conclusion-blue = rgb("3c85c6")
#let ink = black
#let date-format = "[day]/[month]/[year]"
#let to-date(s) = toml(bytes("date = " + s)).date
#let header-bottom = 34.278mm

#let style(body) = {
  set text(
    font: ("Inter", "Noto Sans HK"),
    size: 11pt,
    fill: ink,
    weight: 450,
    lang: "zh",
    region: "hk",
  )
  set smartquote(enabled: false)
  set par(justify: false, leading: 0.59em, spacing: 0.8em)
  set heading(numbering: "1.1")
  show heading.where(level: 1): it => block(
    above: 0pt,
    below: if counter(heading).at(it.location()).first() == 1 {
      24.75pt
    } else {
      5.3pt
    },
    text(fill: primary, size: 13pt, weight: 500)[
      第#numbering("一", ..counter(heading).at(it.location()))部分：#it.body（共三部分）
    ],
  )
  show heading.where(level: 2): it => block(
    width: 100%,
    height: 15mm,
    fill: primary,
    stroke: table-heading + 3pt,
    inset: (x: 4pt, y: 0pt),
    above: 0pt,
    below: if it.at("label", default: none) == <gut-microbiota-analysis> {
      2.2mm
    } else {
      12pt
    },
    align(horizon, text(fill: white, size: 12pt, weight: 650)[
      #if it.numbering != none {
        counter(heading).display(it.numbering)
        h(0.35em)
      }#it.body
    ]),
  )
  body
}


// Patient information and logos share one flow layout.
#let page-header(report) = {
  set text(size: 7pt, fill: black)
  table(
    columns: (0.8fr, 1fr, 1.7fr, 13.31mm, 12.7mm),
    column-gutter: (2mm, 2mm, 4mm, 4.68mm),
    rows: (auto, auto, auto),
    row-gutter: 1.5mm,
    stroke: none,
    inset: 0pt,
    align: horizon,
    [#report.client.name],
    [#text(fill: primary.darken(30%))[出生日期 DOB:] #to-date(
        report.client.date_of_birth,
      ).display(date-format)],
    [#text(fill: primary.darken(30%))[收集日期 Date of Collection:] #to-date(
        report.sample.collected_date,
      ).display(date-format)],
    table.cell(rowspan: 2, align: top)[#image(
      "images/canva-gutolution-logo.png",
      width: 13.31mm,
    )],
    table.cell(rowspan: 2, align: top)[#image(
      "images/canva-hkezc-logo.png",
      width: 12.7mm,
    )],
    [],
    [#text(fill: primary.darken(30%))[性別 Gender:] #report.client.gender],
    [#text(fill: primary.darken(30%))[報告日期 Report Date:] #to-date(
        report.report.date,
      ).display(date-format)],
    table.cell(colspan: 5)[
      #text(
        size: 10pt,
        fill: primary,
        weight: 600,
      )[qP2 濕敏腸道菌檢測 qP2 Gut microbiome analysis for Allergy and Eczema]
    ],
  )
}

#let result-arrow(size: 3mm) = rotate(180deg, reflow: true, polygon.regular(
  vertices: 3,
  size: size,
  stroke: none,
  fill: gradient.linear(gray.lighten(80%), gray.darken(20%), angle: 90deg),
))

#let page-footer = align(right, context text(
  fill: black,
  size: 10pt,
)[Page #counter(page).display() / #counter(page).final().at(0)])
#let page-style(report) = body => {
  set page(
    paper: "a4",
    margin: (top: 39.278mm, left: 25.4mm, right: 25.585mm, bottom: 25.4mm),
    header: page-header(report),
    header-ascent: 39.278mm - header-bottom,
    footer: page-footer,
    footer-descent: 12mm,
  )
  body
}

#let balance-labels = (
  "嚴重失衡",
  "中度失衡",
  "輕度失衡",
  "大致平衡",
  "高度平衡",
)
#let balance-english = (
  "Severe Imbalance",
  "Moderate Imbalance",
  "Mild Imbalance",
  "Generally Balanced",
  "Well Balanced",
)
#let balance-colors = (
  black,
  rgb("cc0000"),
  rgb("e69138"),
  rgb("6aa84f"),
  rgb("3c78d8"),
)
#let result-labels = ("嚴重過少", "輕微過少", "平衡", "輕微過多", "嚴重過多")
#let result-colors = (
  rgb("8562ea"),
  rgb("76b9f0"),
  rgb("67902c"),
  rgb("b83143"),
  rgb("736661"),
)
// Keep the marker and the bordered scale in one layout, with a fixed small gap.
#let balance-slider(rating) = table(
  columns: (1fr,) * 5,
  rows: (auto, 18.5mm),
  row-gutter: 0.5mm,
  stroke: (x, y) => if y == 1 { black + 0.75pt },
  fill: (x, y) => if y == 1 { balance-colors.at(x) },
  inset: (x, y) => if y == 1 { (x: 1mm, y: 2mm) } else { 0pt },
  align: center + horizon,
  ..range(5).map(i => if rating == i + 1 {
    result-arrow(size: 5mm)
  } else {
    []
  }),
  ..range(5).map(i => text(size: 12pt, fill: white, weight: 600)[
    #balance-labels.at(i) \ #text(size: 11pt, balance-english.at(i))
  ]),
)
