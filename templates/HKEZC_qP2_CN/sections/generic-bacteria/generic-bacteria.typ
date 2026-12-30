#import "../../lib.typ": *
// Match interpretation copy by scientific name; derive display IDs from array order.
#let organism-result(report, name) = {
  let group = if report.harmful_bacteria.any(entry => entry.name == name) {
    "harmful_bacteria"
  } else {
    "probiotics"
  }
  let entries = report.at(group)
  let index = entries.position(entry => entry.name == name)
  assert(index != none, message: "Missing report organism: " + name)
  let prefix = if group == "harmful_bacteria" { "HM" } else { "P" }
  (id: prefix + str(index + 1), rating: entries.at(index).relative_abundance)
}


#let organism-title(id, zh, en, rating: none) = text(
  size: 11pt,
  weight: 600,
)[#id  #zh  #text(style: "italic", en)（#if rating == none { h(2em) } else { result-labels.at(rating - 1) }）]

#let probiotic-card(report, en, body) = block(
  breakable: false,
  width: 100%,
  above: 0pt,
  below: 10mm,
)[
  #block(
    width: 100%,
    fill: table-heading,
    stroke: black + 0.75pt,
    height: 11.642mm,
    inset: (x: 2mm, y: 0pt),
    above: 0pt,
    below: 0pt,
  )[
    #align(horizon, organism-title(
      organism-result(report, en).id,
      organism-zh(en),
      en,
      rating: organism-result(report, en).rating,
    ))
  ]
  #layout(size => {
    let content = block(width: size.width, inset: (x: 2mm, y: 5mm), body)
    block(
      width: 100%,
      height: calc.max(48mm, measure(content).height),
      stroke: black + 0.75pt,
      above: 0pt,
      below: 0pt,
      content,
    )
  })
]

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
    height: 14.288mm,
    inset: (x: 2mm, y: 0pt),
    below: 0pt,
  )[#align(horizon, organism-title(
    organism-result(report, en).id,
    organism-zh(en),
    en,
    rating: organism-result(report, en).rating,
  ))]
  #table(
    columns: (27%, 73%),
    stroke: black + 0.75pt,
    inset: (x: 5.25pt, y: 9pt),
    text(
      size: 10pt,
      top-edge: 0.8em,
      bottom-edge: 0.2em,
    )[#set par(leading: 1.5pt); 檢測意義 \ Significance],
    significance,
    ..if with-sources {
      (
        text(
          size: 10pt,
        )[#set text(top-edge: 0.8em, bottom-edge: 0.2em); #set par(leading: 1.5pt); 常見來源與相關因素 \ Common Sources and Associated Factors],
        sources,
      )
    } else {
      ()
    },
  )
]
