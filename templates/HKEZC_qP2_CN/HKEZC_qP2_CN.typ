#import "lib.typ": *
#import "sections/front-cover/front-cover.typ": front-cover

#set document(
  title: [qP2 濕敏腸道菌檢測],
)

#let production = sys.inputs.at("production", default: false)
#let report = if production { json(sys.inputs.at("input_json")) } else {
  json("reference/reference.json")
}
#{
  report.client.date_of_birth = to-date(report.client.date_of_birth)
  report.sample.collected_date = to-date(report.sample.collected_date)
  report.report.date = to-date(report.report.date)
}

#show: style

#show: page-style(report)

#let sections = (
  front-cover,
)

#for (i, section) in sections.enumerate() {
  section(report)
}
