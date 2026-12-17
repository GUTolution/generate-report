#import "@preview/hydra:0.6.3": anchor, hydra
#import "@preview/oxifmt:1.0.0": strfmt
#import "@preview/zero:0.7.1": num, set-round

#let numfmt(x, e-notation: false, display-zero: [Not detected]) = {
  if x == 0 and display-zero != none {
    display-zero
  } else if e-notation {
    let s = strfmt("{:.2E}", x)
    if s.contains("E-") {
      let (s1, exponent) = s.split("E-")
      s = s1 + "E-" + strfmt("{:0>2}", int(s.split("E-").at(1)))
    } else if s.contains("E") {
      let (s1, exponent) = s.split("E")
      s = s1 + "E+" + strfmt("{:0>2}", int(s.split("E").at(1)))
    }
    s
  } else {
    [#num(round: (pad: false, precision: 6), group: (separator: none), x)]
  }
}

#let rangefmt(range, e-notation: false) = {
  if range.lower == none {
    [<#numfmt(range.upper, e-notation: e-notation)]
  } else if range.upper == none {
    [>#numfmt(range.lower, e-notation: e-notation)]
  } else {
    [#numfmt(range.lower, e-notation: e-notation) -- #numfmt(range.upper, e-notation: e-notation)]
  }
}

#let date-format = "[day]/[month]/[year]"
#let to-date(s) = toml(bytes("date = " + s)).date

#let primary-container = rgb("#cbe3e9")
#let primary = rgb("0097b2")
#let green = rgb("56bc6c")
#let red = rgb("de4d46")
#let orange = rgb("f1843d")
#let grey = rgb("595959")
#let pie-palette = (
  rgb("#bfd8ec"),
  rgb("#a0c7e5"),
  rgb("#91b6ef"),
  rgb("#7bb7de"),
  rgb("#7a9ec2"),
  rgb("#5d82e2"),
  rgb("#638cca"),
  rgb("#077098"),
)

#let pill(body) = box(
  radius: 50%,
  fill: primary-container,
  inset: (y: 0.4em, x: 0.5em),
  body,
)

#let style(body) = {
  show title: set text(size: 28pt, weight: "medium", tracking: 1.2pt)
  show heading.where(level: 1): set text(size: 18pt, weight: "extrabold", fill: rgb(22, 74, 100))
  set text(size: 11pt, font: "Inter", weight: "regular", features: ("calt",))
  show math.equation: set text(font: "Inter")
  show ">=": math.gt.eq
  show "<=": math.lt.eq
  body
}

#let standard-page-background(section-header: none) = {
  image("images/background-pattern.svg")
  place(top, context {
    let header = image("images/header-background.png", width: 55em)
    box(height: measure(header).height, {
      header
      place(horizon, pad(top: 1em, left: 2em)[= #section-header])
    })
    place(top + end, pad(top: 0.4em, right: 2em, image("images/gutolution-logo-header.svg", width: 10em)))
  })
  place(bottom + end, dx: -1.2cm, dy: -0.55cm, context {
    text(fill: primary, size: 15pt, counter(page).display())
  })
}

#let simple-columns(align-center: true, row-gutter: 0.5em, ..rows) = table(
  columns: 2,
  stroke: none,
  inset: 0em,
  gutter: 0.5em,
  row-gutter: row-gutter,
  ..for (i, content) in rows.pos().enumerate() {
    (align(if calc.rem(i, 2) == 0 and align-center { right } else { left } + bottom, content),)
  },
)

#let page-style = {
  let f(it) = {
    set page(
      paper: "a4",
      header: anchor(),
      margin: (top: 3cm, x: 1.2cm, bottom: 1.2cm),
      number-align: end,
    )
    set text(features: ("cv05",))
    it
  }

  f
}

#let captialize(s) = {
  if s.len() > 0 {
    return upper(s.slice(0, 1)) + s.slice(1)
  }
  s
}

#let platinum-table(
  columns: (1fr, 1fr, 1fr, 1fr, 1fr),
  tnum-cols: (),
  left-align-cols: (),
  small-font-cols: (),
  inset: (x: 0.7em, y: 1em),
  ..values,
) = {
  show: it => tnum-cols.fold(it, (it, col) => {
    show table.cell.where(x: col): cell => if cell.y > 0 { text(number-width: "tabular", cell) } else { cell }
    it
  })
  show: it => left-align-cols.fold(it, (it, col) => {
    show table.cell.where(x: col): cell => if cell.y > 0 { align(start, cell) } else { cell }
    it
  })
  show: it => small-font-cols.fold(it, (it, col) => {
    show table.cell.where(x: col): cell => if cell.y > 0 { text(size: 8pt, cell) } else { cell }
    it
  })

  set table(fill: (x, y) => if y == 0 { primary-container }, inset: inset, stroke: grey.lighten(60%))
  show table.cell: it => if it.y > 0 { text(size: 10pt, it) } else { it }
  show table.cell.where(y: 0): strong
  show table.cell: it => align(horizon + center, text(it))

  table(
    columns: columns,
    ..values
  )
}

#let rank-to-retest-interval(rank) = if rank == 2 { [8-12 weeks] } else if rank == 3 { [6-8 weeks] }
#let detected-to-retest-interval(detected) = if detected { [6-8 weeks] }
#let rank-to-color(rank) = if rank == 2 { orange } else if rank == 3 { red } else { green }
#let detected-to-color(detected) = if detected { red } else { green }
#let display-phyla-rating(rating) = if rating == 1 [Below reference] else if rating == 2 [Within reference] else if (
  rating == 3
) [Above reference]
#let display-endotoxin-rating(rating) = if rating == 1 [Normal] else if (
  rating == 2
) [Borderline] else if rating == 3 [Elevated]
