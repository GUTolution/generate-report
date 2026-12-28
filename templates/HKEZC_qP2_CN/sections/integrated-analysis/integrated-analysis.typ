#import "../../lib.typ": *

#let result-row(entry, prefix, index) = (
  text(
    size: 10pt,
  )[#prefix#(index + 1)  #organism-zh(entry.name) / #text(size: 10pt, style: "italic", entry.name)],
  align(horizon, grid(
    columns: (1fr,) * 5, rows: (auto, auto), row-gutter: 0.5mm, align: center
      + bottom,
    ..range(5).map(i => if entry.relative_abundance == i + 1 {
      result-arrow()
    } else {
      []
    }),
    ..result-colors.map(color => rect(
      width: 100%,
      height: 1.2mm,
      stroke: none,
      fill: color,
    )),
  )),
)

#let integrated-analysis(report) = page[
  #part-title([第二部分：檢測結果及分析（共三部分）], compact: true)
  #title-bar(
    [2.1 腸道微生態平衡分析結果],
    [Gut Microbiota Analysis],
    height: 13.229mm,
    gap: 2.2mm,
    size: 12pt,
  )
  #balance-slider(report.gut_microbiota_analysis_rating)
  #v(0pt)
  #text(
    size: 8pt,
  )[\*參考範圍按年齡及檢測平台設定；不同實驗室之參考值不可直接互相比較。 / Reference ranges are age- and platform-specific and are not interchangeable between laboratories.]
  #v(5.4mm)
  #title-bar(
    [2.2 檢測結果],
    [Test Results],
    height: 14.023mm,
    size: 12pt,
    pale: true,
  )
  #text(
    size: 10pt,
    weight: 600,
  )[潛在有害菌（共4種）\ Potentially Harmful Microorganisms (4 in total)]
  #v(2mm)
  #grid(
    columns: (60%, 40%),
    [],
    grid(columns: (1fr,) * 5, align: center, ..result-labels.map(label => text(
        size: 7pt,
        label,
      ))),
  )
  #table(
    columns: (60%, 40%), align: horizon, stroke: none, inset: (
      x: 0pt,
      y: 3.15mm,
    ),
    ..report
      .harmful_bacteria
      .enumerate()
      .map(((index, entry)) => result-row(entry, "HM", index))
      .flatten(),
  )
  #v(0pt)
  #text(
    size: 10pt,
    weight: 600,
  )[益生菌（共8種）\ Probiotics (8 in total)]
  #table(
    columns: (60%, 40%), align: horizon, stroke: none, inset: (
      x: 0pt,
      y: 3.15mm,
    ),
    ..report
      .probiotics
      .enumerate()
      .map(((index, entry)) => result-row(entry, "P", index))
      .flatten(),
  )
]
