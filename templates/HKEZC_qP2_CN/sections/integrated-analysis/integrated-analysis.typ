#import "../../lib.typ": *

#import "results.typ": organism-rating, checked-rating

#let result-arrow = image("../../images/result-arrow.svg", width: 3mm, height: 2.5mm)
#let result-row(report, id, zh, en) = (
  text(size: 10pt)[#id  #zh #linebreak() #text(size: 10pt, style: "italic", en)],
  align(horizon, {
    let rating = organism-rating(report, id, en)
    grid(columns: (1fr,) * 5, rows: (3.5mm, auto), align: center,
      ..range(5).map(i => if rating == i + 1 { result-arrow } else { [] }),
      ..result-colors.map(color => rect(width: 100%, height: 1.2mm, stroke: none, fill: color)),
    )
  }),
)

#let integrated-analysis(report) = page[
  #part-title([第二部分：檢測結果及分析（共三部分）])
  #title-bar([2.1 腸道微生態平衡分析結果], [Gut Microbiota Analysis])
  #let balance = checked-rating(report.at("integrated_balance_rating", default: none))
  #grid(columns: (1fr,) * 5, align: center,
    ..range(5).map(i => box(height: 4mm, if balance == i + 1 { result-arrow })),
  )
  #balance-bar
  #v(3mm)
  #text(size: 10pt)[參考範圍按年齡及檢測平台設定；不同實驗室之參考值不可直接互相比較。 / Reference ranges are age- and platform-specific and are not interchangeable between laboratories.]
  #v(4mm)
  #title-bar([2.2 檢測結果], [Test Results])
  #text(size: 10pt, weight: 600)[潛在有害菌（共4種）#linebreak() Potentially Harmful Microorganisms (4 in total)]
  #v(2mm)
  #grid(columns: (55%, 45%),
    [],
    grid(columns: (1fr,) * 5, align: center, ..result-labels.map(label => text(size: 7pt, label))),
  )
  #table(columns: (55%, 45%), align: horizon, stroke: none, inset: (y: 1.1mm),
    ..result-row(report, "HM1", "大腸桿菌", "Escherichia coli"),
    ..result-row(report, "HM2", "金黃色葡萄球菌", "Staphylococcus aureus"),
    ..result-row(report, "HM3", "艱難梭菌", "Clostridioides difficile"),
    ..result-row(report, "HM4", "白色念珠菌", "Candida albicans"),
  )
  #v(3mm)
  #text(size: 10pt, weight: 600)[益生菌（共8種）#linebreak() Probiotics (8 in total)]
  #table(columns: (55%, 45%), align: horizon, stroke: none, inset: (y: 1.1mm),
    ..result-row(report, "P1", "短雙歧桿菌", "Bifidobacterium breve"),
    ..result-row(report, "P2", "鼠李糖乳桿菌", "Lacticaseibacillus rhamnosus"),
    ..result-row(report, "P3", "副乾酪乳桿菌", "Lacticaseibacillus paracasei"),
    ..result-row(report, "P4", "植物乳桿菌", "Lactiplantibacillus plantarum"),
    ..result-row(report, "P5", "乳雙歧桿菌", "Bifidobacterium animalis subsp. lactis"),
    ..result-row(report, "P6", "長雙歧桿菌", "Bifidobacterium longum"),
    ..result-row(report, "P7", "唾液乳桿菌", "Ligilactobacillus salivarius"),
    ..result-row(report, "P8", "嗜酸乳桿菌", "Lactobacillus acidophilus"),
  )
]
