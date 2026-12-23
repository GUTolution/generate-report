// Shared styles for the qP2 Canva layout. Imported report values remain unfilled.
#import "sections/report-data.typ": date, display, field
#let translations = yaml("i18n.yaml")
#let organism-zh(name) = translations.at(name).zh_HK
#let primary = rgb("45818e")
#let primary-light = rgb("a2c3c8")
#let primary-container = rgb("f1f7f7")
#let card-heading = rgb("dce5e8")
#let rule = rgb("cbd5d8")
#let ink = rgb("26363d")
#let date-format = "[day]/[month]/[year]"
#let to-date(s) = toml(bytes("date = " + s)).date

#let logos(height: 10mm) = stack(
  dir: ltr,
  spacing: 2mm,
  image("images/gutolution-logo.svg", height: height),
  image("images/hkezc-logo.png", height: height),
)

#let style(body) = {
  set text(
    font: ("Inter", "Noto Sans HK"),
    size: 11pt,
    fill: ink,
    weight: 400,
    lang: "zh",
    region: "hk",
  )
  set par(justify: false, leading: 0.65em, spacing: 0.8em)
  set heading(numbering: none)
  body
}

#let title-bar(zh, en) = block(
  width: 100%,
  fill: primary,
  stroke: primary-light + 0.65pt,
  inset: (x: 2mm, y: 2mm),
  above: 0pt,
  below: 4mm,
  text(fill: white, size: 11pt, weight: 650)[#zh #linebreak() #text(
      size: 11pt,
      en,
    )],
)
#let part-title(zh) = block(above: 0pt, below: 8mm, text(
  fill: primary,
  size: 10pt,
  weight: 600,
  zh,
))

// Space reserved for imported values and result annotations.
#let content-space(height: 25mm, outlined: false) = block(
  width: 100%,
  height: height,
  above: 0pt,
  below: 4mm,
  stroke: if outlined { rule + 0.4pt } else { none },
)
#let blank-rule(width: 100%) = box(width: width, line(
  length: 100%,
  stroke: rule + 0.4pt,
))

#let page-header(report) = {
  grid(
    columns: (1fr, auto),
    column-gutter: 3mm,
    align: top,
    text(size: 6pt)[
      #grid(
        columns: (1fr, 1fr, 1.35fr),
        column-gutter: 2mm,
        row-gutter: 1.5mm,
        [#display(field(field(report, "client"), "name"))],
        [出生日期 DOB: #date(field(field(report, "client"), "date_of_birth"))],
        [收集日期 Date of Collection: #date(field(field(report, "sample"), "collected_date"))],

        [],
        [性別 Gender: #display(field(field(report, "client"), "gender"))],
        [報告日期 Report Date: #date(field(field(report, "report"), "date"))],
      )
    ],
    logos(height: 8mm),
  )
  v(2mm)
  text(
    size: 7.2pt,
    fill: primary,
    weight: 600,
  )[qP2 濕敏腸道菌檢測  qP2 Gut microbiome analysis for Allergy and Eczema]
}
#let page-footer = align(right, context text(
  size: 7.5pt,
)[Page #counter(page).display() / #counter(page).final().at(0)])
#let page-style(report) = body => {
  set page(
    paper: "a4",
    margin: (top: 42mm, x: 25mm, bottom: 18mm),
    header: page-header(report),
    header-ascent: 12mm,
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
#let result-bar = grid(
  columns: (1fr,) * 5, column-gutter: 0pt,
  ..result-colors.map(color => rect(
    width: 100%,
    height: 1.2mm,
    stroke: none,
    fill: color,
  )),
)
#let balance-bar = grid(
  columns: (1fr,) * 5, align: center,
  ..range(5).map(i => block(
    width: 100%,
    height: 17mm,
    inset: (x: 1mm, y: 2mm),
    fill: balance-colors.at(i),
    align(center + horizon, text(size: 8pt, fill: white, weight: 600)[
      #balance-labels.at(i) #linebreak() #text(
        size: 6.6pt,
        balance-english.at(i),
      )
    ]),
  )),
)

// Fixed bilingual copy is supplied by the chapter, alongside its layout.
#let bilingual(zh, en) = {
  set par(leading: 0.65em, spacing: 0.8em)
  let paragraphs(copy) = {
    for (index, part) in copy.split("\n\n").enumerate() {
      if index > 0 { v(3.5mm, weak: false) }
      block(above: 0pt, below: 0pt)[#part]
    }
  }
  paragraphs(zh)
  v(4.5mm, weak: false)
  paragraphs(en)
  v(3mm, weak: true)
}
