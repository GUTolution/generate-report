// Shared styles for the qP2 report.
#import "sections/report-data.typ": date, display
#let translations = yaml("i18n.yaml")
#let organism-zh(name) = translations.at(name).zh_HK
#let primary = rgb("45818e")
#let primary-light = rgb("a2c3c8")
#let primary-container = rgb("f1f7f7")
#let card-heading = rgb("dfe3e9")
#let rule = rgb("cbd5d8")
#let ink = black
#let date-format = "[day]/[month]/[year]"
#let to-date(s) = toml(bytes("date = " + s)).date

#let style(body) = {
  set text(
    font: ("Inter", "Noto Sans HK"),
    size: 11pt,
    fill: ink,
    weight: 450,
    lang: "zh",
    region: "hk",
  )
  set par(justify: false, leading: 0.59em, spacing: 0.8em)
  set heading(numbering: none)
  body
}

// Heading dimensions measured from the Final PDF.
#let title-bar(
  zh,
  en,
  height: 12.965mm,
  size: 11pt,
  pale: false,
  gap: 16pt,
) = block(
  width: 100%,
  height: height,
  fill: primary,
  stroke: if pale { rgb("d0e0e3") + 3pt } else { black + 0.75pt },
  inset: (x: 4pt, y: 0pt),
  above: 0pt,
  below: gap,
  align(horizon, text(fill: white, size: size, weight: 650)[
    #zh \ #en
  ]),
)
#let part-title(zh, compact: false) = block(
  above: if compact { 0pt } else { 18pt },
  below: if compact { 5.3pt } else { 24.75pt },
  text(
    fill: primary,
    size: 13pt,
    weight: 500,
    zh,
  ),
)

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

#let header-label(body) = text(fill: rgb("045b5b"), body)

// Header height follows the body margin so every page uses the same logo positions.
#let page-header(report) = context block(
  height: page.margin.top - 5mm - 14.15mm,
)[
  #place(top + left, dx: 130.80mm, image(
    "images/canva-gutolution-logo.png",
    width: 13.31mm,
  ))
  #place(top + left, dx: 148.79mm, dy: 0.61mm, image(
    "images/canva-hkezc-logo.png",
    width: 12.7mm,
  ))
  #place(top + left, dy: 5.25mm, block(width: 125mm)[
    #set text(size: 7pt, fill: black)
    #grid(
      columns: (0.8fr, 1fr, 1.7fr),
      column-gutter: 2mm,
      row-gutter: 1.5mm,
      [#display(report.client.name)],
      [#header-label[出生日期 DOB:] #date(report.client.date_of_birth)],
      [#header-label[收集日期 Date of Collection:] #date(
          report.sample.collected_date,
        )],

      [],
      [#header-label[性別 Gender:] #display(report.client.gender)],
      [#header-label[報告日期 Report Date:] #date(report.report.date)],
    )
  ])
  #place(top + left, dy: 14.78mm, text(size: 10pt, fill: primary, weight: 600)[
    qP2 濕敏腸道菌檢測  qP2 Gut microbiome analysis for Allergy and Eczema
  ])
]
#let page-footer = align(right, context text(
  fill: black,
  size: 10pt,
)[Page #counter(page).display() / #counter(page).final().at(0)])
#let page-style(report) = body => {
  set page(
    paper: "a4",
    margin: (top: 39.278mm, left: 25.4mm, right: 25.585mm, bottom: 25.4mm),
    header: page-header(report),
    header-ascent: 5mm,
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
#let result-arrow(size: 3mm) = polygon(
  (0pt, 0pt),
  (size, 0pt),
  (size / 2, size * 0.65),
  stroke: none,
  fill: gradient.linear(rgb("64747a"), rgb("e2e7e8"), angle: 90deg),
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

// Explicit text edges keep baseline spacing stable across mixed Latin/CJK fonts.
#let bilingual(
  zh,
  en,
  zh-size: none,
  en-size: none,
  en-fill: none,
  zh-step: 14.547pt,
  en-step: 14.547pt,
  language-gap: 21.094pt,
  paragraph-gap: 18.094pt,
  after: 18pt,
) = context {
  let paragraphs(copy) = {
    for (index, part) in copy.split("\n\n").enumerate() {
      if index > 0 { v(paragraph-gap, weak: false) }
      block(above: 0pt, below: 0pt)[#for (i, line) in (
        part.split("\n").enumerate()
      ) {
        if i > 0 { [\ ] }
        line
      }]
    }
  }
  {
    let size = if zh-size == none { text.size } else { zh-size }
    set text(size: size, top-edge: 0.8em, bottom-edge: 0.2em)
    set par(leading: zh-step - size * 0.8, spacing: 0pt)
    paragraphs(zh)
  }
  v(language-gap, weak: false)
  {
    let size = if en-size == none { text.size } else { en-size }
    set text(size: size, top-edge: 0.8em, bottom-edge: 0.2em)
    if en-fill == none {
      set par(leading: en-step - size * 0.8, spacing: 0pt)
      paragraphs(en)
    } else {
      set text(fill: en-fill)
      set par(leading: en-step - size * 0.8, spacing: 0pt)
      paragraphs(en)
    }
  }
  v(after, weak: true)
}

#let card-bilingual(
  zh,
  en,
  spacious: false,
  en-fill: rgb("434343"),
) = bilingual(
  zh,
  en,
  after: 0pt,
  zh-size: 11pt,
  en-size: 10pt,
  en-fill: en-fill,
  zh-step: if spacious { 14.547pt } else { 12.65pt },
  en-step: if spacious { 13.225pt } else { 11.5pt },
  language-gap: if spacious { 15.97pt } else { 14.15pt },
)

#let harmful-bilingual(zh, en, spacious: false) = bilingual(
  zh,
  en,
  after: 0pt,
  zh-size: 11pt,
  en-size: 10pt,
  en-fill: rgb("434343"),
  zh-step: if spacious { 14.547pt } else { 12.65pt },
  en-step: if spacious { 13.225pt } else { 11.5pt },
  language-gap: if spacious { 17.95pt } else { 14.15pt },
)
