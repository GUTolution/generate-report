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

// Preview without inputs stays blank; production values come from the supplied JSON.
#let production-input = sys.inputs.at("production", default: false)
#let production = production-input == true or production-input == "true"
#let report = if production {
  json(sys.inputs.at("input_json"))
} else {
  let panel = json("reference/reference.json")
  (
    report: (:),
    client: (:),
    sample: (:),
    gut_microbiota_analysis_rating: none,
    harmful_bacteria: panel.harmful_bacteria.map(entry => (
      name: entry.name,
      relative_abundance: none,
    )),
    probiotics: panel.probiotics.map(entry => (
      name: entry.name,
      relative_abundance: none,
    )),
  )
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
