#import "../../lib.typ": *
#import "../integrated-analysis/results.typ": organism-result

#let organism-title(id, zh, en, rating: none) = text(
  size: 11pt,
  weight: 600,
)[#id  #zh  #text(style: "italic", en)（#if rating == none { h(2em) } else { result-labels.at(rating - 1) }）]

#let probiotic-card(report, en, body) = {
  let dimensions = (
    "Bifidobacterium breve": (
      head: 31.5pt,
      body: 128pt,
      top: 12pt,
      bottom: 10pt,
      gap: 30pt,
    ),
    "Lacticaseibacillus rhamnosus": (
      head: 33pt,
      body: 175pt,
      top: 12pt,
      bottom: 10pt,
      gap: 30pt,
    ),
    "Lacticaseibacillus paracasei": (
      head: 33pt,
      body: 148pt,
      top: 14pt,
      bottom: 10pt,
      gap: 28pt,
    ),
    "Lactiplantibacillus plantarum": (
      head: 33pt,
      body: 124pt,
      top: 20pt,
      bottom: 10pt,
      gap: 30pt,
    ),
    "Bifidobacterium animalis subsp. lactis": (
      head: 33pt,
      body: 144pt,
      top: 14pt,
      bottom: 10pt,
      gap: 28pt,
    ),
    "Bifidobacterium longum": (
      head: 33pt,
      body: 134pt,
      top: 14pt,
      bottom: 10pt,
      gap: 28pt,
    ),
    "Ligilactobacillus salivarius": (
      head: 33pt,
      body: 132pt,
      top: 20pt,
      bottom: 10pt,
      gap: 30pt,
    ),
    "Lactobacillus acidophilus": (
      head: 33pt,
      body: 140pt,
      top: 14pt,
      bottom: 10pt,
      gap: 28pt,
    ),
  ).at(en)
  block(breakable: false, width: 100%, above: 0pt, below: 0pt)[
    #block(
      width: 100%,
      fill: rgb("d0e0e3"),
      stroke: black + 0.75pt,
      height: dimensions.head,
      inset: (x: 5.25pt, y: 10pt),
      above: 0pt,
      below: 0pt,
    )[
      #organism-title(
        organism-result(report, en).id,
        organism-zh(en),
        en,
        rating: organism-result(report, en).rating,
      )
    ]
    #layout(size => {
      let content = block(
        width: size.width,
        inset: (
          left: 5.25pt,
          right: 5.25pt,
          top: dimensions.top,
          bottom: dimensions.bottom,
        ),
        body,
      )
      block(
        width: 100%,
        height: calc.max(dimensions.body, measure(content).height),
        stroke: black + 0.75pt,
        above: 0pt,
        below: 0pt,
        content,
      )
    })
  ]
  v(dimensions.gap, weak: false)
}

#let sources-row(body) = table(
  columns: (27%, 73%),
  stroke: black + 0.75pt,
  inset: 2mm,
  text(
    size: 10pt,
  )[#set text(top-edge: 0.8em, bottom-edge: 0.2em); #set par(leading: 1.5pt); 常見來源與相關因素 #linebreak() Common Sources and Associated Factors],
  body,
)

#let harmful-card(
  report,
  en,
  significance: [],
  sources: [],
  with-sources: true,
) = block(breakable: false, width: 100%, above: 0pt, below: 15pt)[
  #block(
    width: 100%,
    fill: card-heading,
    stroke: black + 0.75pt,
    height: 40.5pt,
    inset: (x: 5.25pt, y: 16pt),
    below: 0pt,
  )[#organism-title(
    organism-result(report, en).id,
    organism-zh(en),
    en,
    rating: organism-result(report, en).rating,
  )]
  #table(
    columns: (27%, 73%),
    stroke: black + 0.75pt,
    inset: (x: 5.25pt, y: 9pt),
    text(
      size: 10pt,
      top-edge: 0.8em,
      bottom-edge: 0.2em,
    )[#set par(leading: 1.5pt); 檢測意義 #linebreak() Significance],
    significance,
    ..if with-sources {
      (
        text(
          size: 10pt,
        )[#set text(top-edge: 0.8em, bottom-edge: 0.2em); #set par(leading: 1.5pt); 常見來源與相關因素 #linebreak() Common Sources and Associated Factors],
        sources,
      )
    } else {
      ()
    },
  )
]
