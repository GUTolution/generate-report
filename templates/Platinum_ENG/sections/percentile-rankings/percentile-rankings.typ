#import "../../lib.typ": *
#import "@preview/sigfig:0.1.0": round
#import "@preview/suiji:0.5.1": gen-rng-f, uniform-f

#let random-num-from-normal-distrib(k) = {
  let rng = gen-rng-f(629)
  let values = ()

  for _ in range(k) {
    let (next-rng, u) = uniform-f(rng)
    rng = next-rng
    values.push(-calc.ln(1 - u) / 2)
  }

  values
}

#let client-info(report) = {
  show table.cell.where(x: 0): set text(weight: "bold")
  show table.cell: set text(size: 13pt, fill: rgb("164A64"))
  box(width: 11cm, table(
    columns: (auto, 1fr),
    align: left + horizon,
    inset: (y: 0.35em),
    stroke: gray.lighten(40%),
    fill: white,
    [Client Name:], [#report.client.name],
    [Sample Received:], pill[#report.sample_collected_date.display(date-format)],
    [Sample ID:], [#report.sample_id],
    [Report No.:], [#report.report_id],
  ))
}

#let introduction = {
  [== Introduction to Bottom Percentile Ranking]
  v(0.3cm)
  stack(spacing: 4pt, box(width: 33%, stack(dir: ltr, align(left)[0%], align(right)[100%])), box(height: 1.5cm, {
    align(horizon, line(length: 33%))
    for x in random-num-from-normal-distrib(5) {
      place(center + horizon, dx: x * 25%, circle(radius: 3.5pt, fill: black))
    }
    for x in random-num-from-normal-distrib(5) {
      place(center + horizon, dx: -x * 25%, circle(radius: 3.5pt, fill: black))
    }
    place(left + horizon, dx: 25%, circle(radius: 5pt, fill: primary))
    place(left + horizon, dx: 22%, dy: 16pt)[20%]
  }))
  box(width: 80%, align(left)[
    The bottom percentile ranking represents the rank of the sample value of a specific bacterium among all sample values in a reference population sorted in ascending order.

    In the above example, a bottom percentile ranking of 20% means that 20% of the reference population, i.e. 2 of 10 samples, have a lower sample value than this sample.

    A bottom percentile ranking of 0% means this sample value is smaller than or equal to the minimum value in the sample population, while a bottom percentile ranking of 100% means it is greater than or equal to the maximum value.
  ])
}

#let pathogens-rankings(report) = {
  [== Pathogens and Opportunistic Bacteria\ ]
  [_Percentiles are not shown for some toxin genes\ because sequencing depth is too low to rank them reliably._]
  platinum-table(
    columns: (53%, 35%),
    left-align-cols: (0,),
    tnum-cols: (1,),
    table.header(align(left)[Bacteria], [Bottom percentile (%)]),
    ..for bacteria_percentile_ranking in report.percentile_ranking.pathogens {
      ([_#bacteria_percentile_ranking.name _], [#strfmt("{:.1}", bacteria_percentile_ranking.value * 100.0)])
    },
  )
}

#let note = box(width: 80%, align(left)[
  #align(center)[== Note]
  #set par(justify: true)
  The established reference ranges of organisms in the main report are independent of their percentile rankings.

  *Reference ranges*: established from clinical datasets and scientific literature.

  *Percentile rankings*: a descriptive statistic derived from the in-house reference population, provided as supplementary information only.

  A high percentile does not mean a result is outside its reference range. Use the reference ranges in the main report to interpret results.
])

#let percentile-rankings(report) = page(background: standard-page-background(section-header: [Percentile Rankings]), {
  set align(center)
  client-info(report)

  v(0.5cm)
  introduction

  v(0.5cm)
  pathogens-rankings(report)
  
  v(0.5cm)
  note
})
