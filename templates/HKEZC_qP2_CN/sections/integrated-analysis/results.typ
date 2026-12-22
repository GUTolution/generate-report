// Same 1-based rating convention as HKEZC_CN. Missing results stay blank.
#let checked-rating(value) = {
  assert(value == none or (type(value) == int and value >= 1 and value <= 5),
    message: "qP2 ratings must be null or an integer from 1 to 5")
  value
}

#let organism-rating(report, id, name, aliases: ()) = {
  let group = if id.starts-with("HM") { "harmful_bacteria" } else { "probiotics" }
  let entries = report.at(group, default: ())
  assert(type(entries) == array, message: group + " must be an array")
  let matches = entries.filter(entry => {
    let label = entry.at("name", default: "")
    let english = if type(label) == dictionary { label.at("en_HK", default: "") } else { label }
    // An explicit ID takes precedence; never match by array order.
    if entry.at("id", default: none) != none {
      entry.id == id
    } else {
      ((name,) + aliases).contains(english)
    }
  })
  assert(matches.len() <= 1, message: "Duplicate qP2 result: " + id)
  if matches.len() == 0 { none } else {
    checked-rating(matches.first().at("relative_abundance", default: none))
  }
}
