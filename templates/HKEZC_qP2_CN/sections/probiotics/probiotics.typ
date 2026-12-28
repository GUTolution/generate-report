#import "../../lib.typ": *
#import "../generic-bacteria/generic-bacteria.typ": probiotic-card

#let descriptions = yaml("descriptions.yaml")

#let probiotics(report) = {
  pagebreak(weak: true)
  let groups = (
    descriptions.slice(0, 2),
    descriptions.slice(2, 5),
    descriptions.slice(5),
  )
  for (index, group) in groups.enumerate() {
    page(margin: (
      top: if index == 0 { 41.889mm } else { 43.882mm },
      left: 25.4mm,
      right: 25.585mm,
      bottom: 25.4mm,
    ))[
      #if index == 0 {
        title-bar(
          [2.4 益生菌解讀 - 共8個菌種],
          [Probiotics - 8 species in total],
          gap: 10.457mm,
        )
      }
      #for entry in group {
        probiotic-card(report, entry.name, card-bilingual(
          entry.description.zh,
          entry.description.en,
        ))
      }
      #if index == groups.len() - 1 [
        #v(1fr)
        #text(fill: rgb("134f5c"), size: 8pt)[
          以上內容為健康資訊，不構成診斷或治療建議。如有持續或嚴重的腸胃或皮膚症狀，請諮詢醫生。\
          _The information above is for general health education and does not constitute a diagnosis or treatment advice. Please consult a doctor if gastrointestinal or skin symptoms persist or are severe._
        ]
      ]
    ]
  }
}
