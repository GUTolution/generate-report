#import "../../lib.typ": *
#import "../generic-bacteria/generic-bacteria.typ": probiotic-card

#let descriptions = yaml("descriptions.yaml")

#let probiotics(report) = page(
  margin: (
    top: 4.2cm,
    left: 25.4mm,
    right: 25.585mm,
    bottom: 25.4mm,
  ),
  header-ascent: 4.2cm - header-bottom,
)[
  #set text(size: 11pt, fill: black, top-edge: 0.8em, bottom-edge: 0.2em)
  #set par(leading: 3.85pt, spacing: 18.094pt)
  #heading(level: 2)[益生菌解讀 - 共8個菌種 \ Probiotics - 8 species in total]
  #v(6.2mm)
  #for entry in descriptions {
    probiotic-card(report, entry.name, [
      #block(above: 0pt, below: 0pt)[
        #entry.description.zh
      ]
      #v(14.15pt)
      #block(above: 0pt, below: 0pt)[
        #set text(size: 10pt, fill: body-muted)
        #set par(leading: 3.5pt)
        #entry.description.en
      ]
    ])
  }
  #v(1fr)
  #text(fill: primary.darken(40%), size: 8pt)[
    以上內容為健康資訊，不構成診斷或治療建議。如有持續或嚴重的腸胃或皮膚症狀，請諮詢醫生。\
    _The information above is for general health education and does not constitute a diagnosis or treatment advice. Please consult a doctor if gastrointestinal or skin symptoms persist or are severe._
  ]
]
