#import "lib.typ": *
#import "sections/front-cover/front-cover.typ": front-cover
#import "sections/introduction/introduction.typ": introduction
#import "sections/integrated-analysis/integrated-analysis.typ": (
  integrated-analysis,
)
#import "sections/harmful-bacteria/harmful-bacteria.typ": harmful-bacteria
#import "sections/probiotics/probiotics.typ": probiotics
#import "sections/references/references.typ": references
#import "sections/disclaimer/disclaimer.typ": disclaimer

#set document(title: [qP2 濕敏腸道菌檢測], author: "GUTolution")

// The reference input demonstrates a complete report with fictional values.
#let production-input = sys.inputs.at("production", default: false)
#let production = production-input == true or production-input == "true"
#let report = if production {
  json(sys.inputs.at("input_json"))
} else {
  json("reference/reference.json")
}

#show: style
#show: page-style(report)

#let sections = (
  front-cover,
  introduction,
  integrated-analysis,
  harmful-bacteria,
  probiotics,
  references,
  disclaimer,
)
#for section in sections { section(report) }
