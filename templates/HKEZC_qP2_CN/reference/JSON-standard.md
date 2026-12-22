# qP2 Input Specification

This specification defines the input required to generate the HKEZC_qP2_CN report.

## Files

- schema.json: JSON Schema Draft 2020-12 validation rules.
- qp2-reference.json: blank input template used by the default preview.
- qp2-test.json: complete fictional customer data for testing. These are not real clinical results.

## Fields and Report Locations

| Field | Format or allowed values | PDF location |
|---|---|---|
| schema_version | Fixed string: 1.0 | Not displayed |
| report.id | Report identifier, up to 64 characters | Cover |
| report.date | YYYY-MM-DD | Header |
| client.name | Patient full name, up to 100 characters | Cover and header |
| client.date_of_birth | YYYY-MM-DD | Cover and header |
| client.gender | Male / Female / Other / Unknown | Cover and header; displayed as supplied |
| sample.id | Sample identifier, up to 64 characters | Cover |
| sample.collected_date | YYYY-MM-DD | Cover and header |
| integrated_balance_rating | Integer from 1 to 5 | Arrow in section 2.1 |
| harmful_bacteria | Exactly four entries: HM1-HM4 | Arrows in section 2.2; rating text in section 2.3 |
| probiotics | Exactly eight entries: P1-P8 | Arrows in section 2.2; rating text in section 2.4 |

All structural fields must be present. Customer, sample, report and rating values may be null when not supplied; the corresponding area remains blank. Dates are displayed as DD/MM/YYYY. Empty strings are not accepted in place of null.

The cover sample table contains the sample ID and collection date. The personal details form a two-by-two grid: patient full name and date of birth in the first row, gender and report ID in the second row.

Each organism entry must contain id, name.en_HK and relative_abundance. IDs and English names must match the fixed pairs below. Array order does not matter. Organisms must not be duplicated, omitted or replaced. The schema rejects additional fields.

## Organism Panel

| ID | Required name.en_HK |
|---|---|
| HM1 | Escherichia coli |
| HM2 | Staphylococcus aureus |
| HM3 | Clostridioides difficile |
| HM4 | Candida albicans |
| P1 | Bifidobacterium breve |
| P2 | Lacticaseibacillus rhamnosus |
| P3 | Lacticaseibacillus paracasei |
| P4 | Lactiplantibacillus plantarum |
| P5 | Bifidobacterium animalis subsp. lactis |
| P6 | Bifidobacterium longum |
| P7 | Ligilactobacillus salivarius |
| P8 | Lactobacillus acidophilus |

## Rating Definitions

| Value | integrated_balance_rating | Organism relative_abundance |
|---|---|---|
| 1 | Severe imbalance | Severely low |
| 2 | Moderate imbalance | Slightly low |
| 3 | Mild imbalance | Balanced |
| 4 | Generally balanced | Slightly high |
| 5 | Well balanced | Severely high |

The relative_abundance field contains a rating integer. It does not contain a percentage or a raw qPCR measurement. A null rating must not encode "not detected". The template does not calculate ratings from raw measurements or generate clinical recommendations. Rating labels in the Chinese report are displayed in Chinese.

A supplied rating places one downward arrow over the corresponding scale segment. The same organism rating supplies the text in parentheses on its interpretation card. A null rating leaves both the arrow and the parenthetical value blank.

## Validation

The Windows application validates the JSON against schema.json before generating a report. Validation errors identify the relevant JSON paths.

For standalone generation, validate the input with a JSON Schema validator supporting Draft 2020-12 and date format validation. Typst compilation does not run the full JSON Schema validator. Data providers must also check the chronological consistency of dates.

## Generating a Report

In the Windows application, select HKEZC_qP2_CN and import the customer JSON. The PDF is saved beside the input JSON. Its filename uses the portion of the input filename before the first underscore, followed by _HKEZC_qP2_CN.pdf.

To generate directly with Typst, run this command from the repository root, replacing the executable path as needed:

    typst compile --root . --font-path templates/HKEZC_qP2_CN/fonts --input production=true --input input_json=/templates/HKEZC_qP2_CN/reference/qp2-test.json templates/HKEZC_qP2_CN/HKEZC_qP2_CN.typ customer.pdf

If production is omitted, the template uses the blank preview input.

Keep shared example files limited to fictional data. Store real customer inputs in the ignored input directory within the workspace.
