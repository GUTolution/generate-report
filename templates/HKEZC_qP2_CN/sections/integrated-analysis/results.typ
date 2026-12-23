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
