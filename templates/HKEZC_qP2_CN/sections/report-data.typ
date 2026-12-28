// Required values are accessed directly so missing input fields fail compilation.
#let display(value) = str(value)
#let date(value) = {
  let pieces = value.split("-")
  assert(pieces.len() == 3, message: "Expected an ISO date (YYYY-MM-DD)")
  pieces.at(2) + "/" + pieces.at(1) + "/" + pieces.at(0)
}
