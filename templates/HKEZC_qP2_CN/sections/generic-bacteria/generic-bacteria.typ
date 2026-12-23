#import "../../lib.typ": *
#import "../integrated-analysis/results.typ": organism-result

#let organism-title(id, zh, en, rating: none) = text(
  size: 10pt,
  weight: 600,
)[#id  #zh  #text(style: "italic", en)（#if rating == none { h(2em) } else { result-labels.at(rating - 1) }）]

#let probiotic-card(report, en, body) = block(
  breakable: false,
  width: 100%,
  below: 9mm,
)[
  #block(
    width: 100%,
    fill: rgb("d0e0e4"),
    stroke: rgb("555555") + 0.5pt,
    inset: 2mm,
    below: 0pt,
  )[#organism-title(
    organism-result(report, en).id,
    organism-zh(en),
    en,
    rating: organism-result(report, en).rating,
  )]
  #block(
    width: 100%,
    stroke: rgb("555555") + 0.5pt,
    inset: 2.5mm,
    above: 0pt,
  )[#body]
]

#let sources-row(body) = table(
  columns: (28%, 72%),
  stroke: rgb("555555") + 0.5pt,
  inset: 2mm,
  text(
    size: 10pt,
  )[常見來源與相關因素 #linebreak() Common Sources and Associated Factors],
  body,
)

#let harmful-card(
  report,
  en,
  significance: [],
  sources: [],
  with-sources: true,
) = block(breakable: false, width: 100%, below: 9mm)[
  #block(
    width: 100%,
    fill: card-heading,
    stroke: rgb("555555") + 0.5pt,
    inset: 2mm,
    below: 0pt,
  )[#organism-title(
    organism-result(report, en).id,
    organism-zh(en),
    en,
    rating: organism-result(report, en).rating,
  )]
  #table(
    columns: (28%, 72%),
    stroke: rgb("555555") + 0.5pt,
    inset: 2mm,
    text(size: 10pt)[檢測意義 #linebreak() Significance], significance,
    ..if with-sources {
      (
        text(
          size: 10pt,
        )[常見來源與相關因素 #linebreak() Common Sources and Associated Factors],
        sources,
      )
    } else {
      ()
    },
  )
]
