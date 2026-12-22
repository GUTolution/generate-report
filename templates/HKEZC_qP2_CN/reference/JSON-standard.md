# qP2 Input Specification v1.0

This specification is defined by the report template team for testers and data providers.

## Files

- schema.json: JSON Schema Draft 2020-12 validation rules.
- qp2-reference.json: blank input template used by the default preview.
- qp2-test.json: complete fictional customer data for testing only. Its values are not real clinical results.

## Fields and Report Locations

| Field | Format or allowed values | PDF location |
|---|---|---|
| schema_version | Fixed string: 1.0 | Not displayed |
| report.id | Report identifier | Cover |
| report.date | YYYY-MM-DD | Header |
| client.id | Customer identifier | Cover |
| client.name | Customer name, up to 100 characters | Reserved metadata; currently not displayed |
| client.date_of_birth | YYYY-MM-DD | Cover and header |
| client.gender | Male / Female / Other / Unknown | Cover and header; displayed as the supplied English value |
| sample.id | Sample identifier | Cover |
| sample.collected_date | YYYY-MM-DD | Cover and header |
| sample.quality_grade | A / B / C / NA | Cover; NA is distinct from a missing value |
| sample.total_mass_ug | Non-negative number, in µg | Cover; zero is displayed normally |
| integrated_balance_rating | Integer from 1 to 5 | Tick in section 2.1 |
| harmful_bacteria | Exactly four entries: HM1–HM4 | Ticks in section 2.2 and rating text in parentheses in section 2.3 |
| probiotics | Exactly eight entries: P1–P8 | Ticks in section 2.2 and rating text in parentheses in section 2.4 |

Customer, sample, report and rating values may be null to indicate that a value has not been supplied; the corresponding report area remains blank. All structural fields must be present. Identifiers are limited to 64 characters. Dates are displayed as DD/MM/YYYY in the PDF.

Each organism entry must contain id, name.en_HK and relative_abundance. IDs and English names must match the fixed pairs in the blank template. Array order does not matter. Organisms must not be duplicated, omitted or replaced. The schema rejects additional fields.

## Rating Definitions

| Value | integrated_balance_rating | Organism relative_abundance |
|---|---|---|
| 1 | Severe imbalance | Severely low |
| 2 | Moderate imbalance | Slightly low |
| 3 | Mild imbalance | Balanced |
| 4 | Generally balanced | Slightly high |
| 5 | Well balanced | Severely high |

The relative_abundance field follows the existing HKEZC naming convention. It contains a **rating integer, not a percentage or a raw qPCR measurement**. A null rating must not be used to encode “not detected”. The template does not calculate ratings from raw measurements or generate clinical recommendations. Rating labels in the Chinese report remain in Chinese.

The Qubit fluorometer and agarose gel electrophoresis method descriptions are fixed report text.

## Validation

Validate input with a JSON Schema validator that supports Draft 2020-12, with date format validation enabled. In PowerShell 7, Test-Json accepts the LiteralPath and SchemaFile parameters. Data providers must also check the chronological consistency of dates.

Typst does not automatically run full schema validation. The rendering layer still accepts some legacy input, including missing fields and matching organisms by English name; this does not mean that such input conforms to v1.0. Production input must pass schema validation first.

## Generating a Report

Run the following command from the repository root. Replace typst with the local executable path if necessary:

    typst compile --root . --font-path templates/HKEZC_qP2_CN/fonts --input production=true --input input_json=/templates/HKEZC_qP2_CN/reference/qp2-test.json templates/HKEZC_qP2_CN/HKEZC_qP2_CN.typ customer.pdf

If production is omitted, the template uses the blank preview input.

The qP2 reference directory has a specific Git ignore exception so that the specification and fictional examples can be distributed with the code. The legacy reference.json file remains ignored. Store only fictional data in the shared reference files; keep real customer inputs in an ignored input directory within the workspace.

The Rust application's template selector does not yet include qP2. Reports are currently generated directly with Typst.
