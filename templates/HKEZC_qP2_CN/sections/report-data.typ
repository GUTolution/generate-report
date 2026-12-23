// Input values are supplied by the report JSON; null leaves the template blank.
#let field(record, key) = if type(record) == dictionary {
  record.at(key, default: none)
} else {
  none
}
#let display(value) = if value == none { [] } else { str(value) }
#let date(value) = if value == none {
  []
} else {
  let pieces = value.split("-")
  if pieces.len() == 3 {
    pieces.at(2) + "/" + pieces.at(1) + "/" + pieces.at(0)
  } else {
    value
  }
}
