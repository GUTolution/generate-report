#import "../../lib.typ": *
#import "../generic-bacteria/generic-bacteria.typ": harmful-card

#let descriptions = yaml("descriptions.yaml")

#let harmful-bacteria(report) = {
  pagebreak(weak: true)
  for (index, group) in descriptions.chunks(2).enumerate() {
    page(margin: (
      top: if index == 0 { 38.749mm } else { 43.882mm },
      left: 25.4mm,
      right: 25.585mm,
      bottom: 25.4mm,
    ))[
      #if index == 0 {
        title-bar(
          [2.3 潛在有害菌解讀 - 共4個菌種],
          [Potentially Harmful Microorganisms - 4 species in total],
        )
      }
      #for entry in group {
        harmful-card(
          report,
          entry.name,
          significance: harmful-bilingual(
            entry.significance.zh,
            entry.significance.en,
          ),
          sources: harmful-bilingual(entry.sources.zh, entry.sources.en),
        )
      }
    ]
  }
}
