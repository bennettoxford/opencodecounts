# OpenCodeCounts

The `opencodecounts` R package provides easy access to yearly summaries
of clinical code usage in England. The package makes NHS England’s
published datasets available in R and an interactive online tool,
covering SNOMED CT codes in primary care and ICD-10/OPCS-4 codes in
secondary care.

You can launch the interactive Shiny app by clicking on [Launch Shiny
App](https://opencodecounts.net). For work in R, all available functions
are documented in the [Function
reference](https://bennettoxford.github.io/opencodecounts/reference/index.html)
section.

The paper describing OpenCodeCounts is available as a preprint on
[medRxiv](https://doi.org/10.1101/2025.10.14.25338005). The source of
the manuscript is in
[`vignettes/articles/occ-manuscript.qmd`](https://bennettoxford.github.io/opencodecounts/vignettes/articles/occ-manuscript.qmd).

## Installation

You can install the `opencodecounts` package in R with:

``` r

# install.packages("pak")
pak::pak("bennettoxford/opencodecounts")
```

## How-to guides

- [How to use the Shiny
  app](https://bennettoxford.github.io/opencodecounts/articles/how-to-use-shiny-app.html)
- [How to use the R
  package](https://bennettoxford.github.io/opencodecounts/articles/how-to-use-R-pkg.html)
- [How to use ICD-10 and OPCS-4
  breakdowns](https://bennettoxford.github.io/opencodecounts/articles/how-to-use-breakdowns.html)
- [How to extract semantic tags from SNOMED CT
  descriptions](https://bennettoxford.github.io/opencodecounts/articles/extract-snomedct-sem-tag.html)

## Available datasets

The table below lists every dataset in the `opencodecounts` R package,
with links to download the tidy data as Parquet files. GP data covers
2011-08-01 to 2026-07-31, and HES data covers 2012-04-01 to 2026-03-31.
Read the vignette for more on each dataset: [Available datasets in
opencodecounts](https://bennettoxford.github.io/opencodecounts/articles/available-datasets.html).

| Function | Description | Tidy data |
|:---|:---|:---|
| [`get_gp_snomed()`](https://bennettoxford.github.io/opencodecounts/reference/get_gp_snomed.md) | GP records, SNOMED CT (v0.2.0) | [Download](https://github.com/bennettoxford/opencodecounts/releases/download/gp-snomed-v0.2.0/gp_snomed.parquet) |
| [`get_hesapc_icd10()`](https://bennettoxford.github.io/opencodecounts/reference/get_hesapc_icd10.md) | HES Admitted Patient Care, ICD-10 diagnoses (v0.2.0) | [Download](https://github.com/bennettoxford/opencodecounts/releases/download/hesapc-icd10-v0.2.0/hesapc_icd10.parquet) |
| [`get_hesapc_icd10_breakdowns()`](https://bennettoxford.github.io/opencodecounts/reference/get_hesapc_icd10_breakdowns.md) | HES Admitted Patient Care, ICD-10 diagnoses, with breakdowns (v0.2.0) | [Download](https://github.com/bennettoxford/opencodecounts/releases/download/hesapc-icd10-breakdowns-v0.2.0/hesapc_icd10_breakdowns.parquet) |
| [`get_hesapc_opcs4()`](https://bennettoxford.github.io/opencodecounts/reference/get_hesapc_opcs4.md) | HES Admitted Patient Care, OPCS-4 procedures (v0.2.0) | [Download](https://github.com/bennettoxford/opencodecounts/releases/download/hesapc-opcs4-v0.2.0/hesapc_opcs4.parquet) |
| [`get_hesapc_opcs4_breakdowns()`](https://bennettoxford.github.io/opencodecounts/reference/get_hesapc_opcs4_breakdowns.md) | HES Admitted Patient Care, OPCS-4 procedures, with breakdowns (v0.2.0) | [Download](https://github.com/bennettoxford/opencodecounts/releases/download/hesapc-opcs4-breakdowns-v0.2.0/hesapc_opcs4_breakdowns.parquet) |

## For developers

See
[DEVELOPERS.md](https://bennettoxford.github.io/opencodecounts/DEVELOPERS.md).

## Licence

### R package

The `opencodecounts` package is licensed under the [MIT
License](https://bennettoxford.github.io/opencodecounts/LICENSE.md).

### Manuscript

The manuscript text and figures are licensed under [CC BY
4.0](https://creativecommons.org/licenses/by/4.0/), the same licence as
the [medRxiv preprint](https://doi.org/10.1101/2025.10.14.25338005).

### Code usage datasets

All code usage datasets are Copyright NHS England and licensed under the
[Open Government Licence
v3.0](https://www.nationalarchives.gov.uk/doc/open-government-licence/version/3/).
Contains public sector information licensed under the Open Government
Licence v3.0.

### SNOMED CT History Substitution Table

SNOMED Clinical Terms® content © International Health Terminology
Standards Development Organisation.
