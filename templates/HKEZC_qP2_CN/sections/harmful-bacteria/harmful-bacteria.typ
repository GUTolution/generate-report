#import "../../lib.typ": *
#import "../generic-bacteria/generic-bacteria.typ": harmful-card

#let descriptions = yaml("descriptions.yaml")

#let harmful-bacteria(report) = page(
  margin: (
    top: 4cm,
    left: 25.4mm,
    right: 25.585mm,
    bottom: 25.4mm,
  ),
  header-ascent: 4cm - header-bottom,
)[
  #set text(size: 11pt, fill: black, top-edge: 0.8em, bottom-edge: 0.2em)
  #set par(leading: 3.85pt, spacing: 18.094pt)
  #heading(
    level: 2,
  )[潛在有害菌解讀 - 共4個菌種 \ Potentially Harmful Microorganisms - 4 species in total]
  #for entry in descriptions {
    harmful-card(
      report,
      entry.name,
      significance: [
        #block(above: 0pt, below: 0pt)[
          #entry.significance.zh
        ]
        #v(14.15pt)
        #block(above: 0pt, below: 0pt)[
          #set text(size: 10pt, fill: body-muted)
          #set par(leading: 3.5pt)
          #entry.significance.en
        ]
      ],
      sources: [
        #block(above: 0pt, below: 0pt)[
          #entry.sources.zh
        ]
        #v(14.15pt)
        #block(above: 0pt, below: 0pt)[
          #set text(size: 10pt, fill: body-muted)
          #set par(leading: 3.5pt)
          #entry.sources.en
        ]
      ],
    )
  }
]
