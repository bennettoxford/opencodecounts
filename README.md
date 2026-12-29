
<!-- README.md is generated from README.Rmd. Please edit that file -->

# OpenCodeCounts <a href="https://opencodecounts.net/"><img src="man/figures/logo.png" align="right" height="138" alt="OpenCodeCounts website" /></a>

<!-- badges: start -->

[![R-CMD-check](https://github.com/bennettoxford/opencodecounts/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/bennettoxford/opencodecounts/actions/workflows/R-CMD-check.yaml)
<!-- badges: end -->

The `opencodecounts` R package provides easy access to yearly summaries
of clinical code usage in England. The package makes NHS England’s
published datasets available in R and an interactive dashboard, covering
primary care (SNOMED CT) and diagnoses (ICD-10) and procedures (OPCS-4)
in hospital admissions.

You can use the [dashboard](https://opencodecounts.net), a Shiny app, in
your browser. For work in R, all available functions are documented in
the [Reference](https://opencodecounts.net/reference/index.html)
section.

Our [OpenCodeCounts
paper](https://opencodecounts.net/articles/occ-manuscript.html)
describes the background, the data and example uses in more detail.

## Installation

You can install the `opencodecounts` package in R with:

``` r
# install.packages("pak")
pak::pak("bennettoxford/opencodecounts")
```

## How-to guides

- [Use the
  dashboard](https://opencodecounts.net/articles/how-to-use-shiny-app.html)
- [Use the R
  package](https://opencodecounts.net/articles/how-to-use-R-pkg.html)
- [Analyse hospital admissions
  breakdowns](https://opencodecounts.net/articles/how-to-use-breakdowns.html)
- [Extract semantic tags from SNOMED CT
  descriptions](https://opencodecounts.net/articles/extract-snomedct-sem-tag.html)

## Available datasets

Read more about each dataset: [primary care (SNOMED
CT)](https://opencodecounts.net/articles/gp-snomed.html), [hospital
admissions, diagnoses
(ICD-10)](https://opencodecounts.net/articles/hesapc-icd10.html) and
[hospital admissions, procedures
(OPCS-4)](https://opencodecounts.net/articles/hesapc-opcs4.html).

Load the data in R with the `get_*()` functions, or download it as
[Parquet](https://parquet.apache.org/) files with the links in the
*Version* column. The *Periods* column shows the number of reporting
years in each dataset. Reporting years run from 1 August to 31 July for
primary care, and from 1 April to 31 March for hospital admissions.

| Function | First period | Last period | Periods | Version |
|:---|:---|:---|---:|---:|
| `get_gp_snomed()` | 2011-12 | 2025-26 | 15 | [0.2.0](https://github.com/bennettoxford/opencodecounts/releases/download/gp-snomed-v0.2.0/gp_snomed.parquet) |
| `get_hesapc_icd10()` | 2012-13 | 2025-26 | 14 | [0.2.0](https://github.com/bennettoxford/opencodecounts/releases/download/hesapc-icd10-v0.2.0/hesapc_icd10.parquet) |
| `get_hesapc_icd10_breakdowns()` | 2012-13 | 2025-26 | 14 | [0.2.0](https://github.com/bennettoxford/opencodecounts/releases/download/hesapc-icd10-breakdowns-v0.2.0/hesapc_icd10_breakdowns.parquet) |
| `get_hesapc_opcs4()` | 2012-13 | 2025-26 | 14 | [0.2.0](https://github.com/bennettoxford/opencodecounts/releases/download/hesapc-opcs4-v0.2.0/hesapc_opcs4.parquet) |
| `get_hesapc_opcs4_breakdowns()` | 2012-13 | 2025-26 | 14 | [0.2.0](https://github.com/bennettoxford/opencodecounts/releases/download/hesapc-opcs4-breakdowns-v0.2.0/hesapc_opcs4_breakdowns.parquet) |

## For developers

See [DEVELOPERS.md](DEVELOPERS.md).

## Licence

### R package

The `opencodecounts` package is licensed under the [MIT
License](LICENSE.md).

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
