#import "lib.typ": *
#import "sections/percentile-rankings/percentile-rankings.typ": percentile-rankings

#set document(
  title: [GUTolution™ Microbiome Test Platinum -- Percentile Rankings],
)

#let production = sys.inputs.at("production", default: false)
#let report = if production { json(sys.inputs.at("input_json")) } else {
  json("reference/MEXAN4378_platinum_report.json")
}

#{
  report.sample_collected_date = to-date(report.sample_collected_date)
  report.client.date_of_birth = to-date(report.client.date_of_birth)
  let phylum_composition_sum = report.microbial_ecosystem.phylum_composition.map(phylum => phylum.abundance).sum()
}

#show: style

#show: page-style

#percentile-rankings(report)
