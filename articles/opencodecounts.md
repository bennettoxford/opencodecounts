# Get started

OpenCodeCounts shows how often clinical codes are used in England each
year. The data comes from the yearly summaries published by NHS England.
Read our [OpenCodeCounts
paper](https://opencodecounts.net/articles/occ-manuscript.md) for more
background.

## Available datasets

Load the data in R with the `get_*()` functions, or download it as
[Parquet](https://parquet.apache.org/) files with the links in the *Data
version* column. Reporting years run from 1 August to 31 July for
primary care, and from 1 April to 31 March for hospital admissions.

| Function | First period | Last period | Periods | Data version |
|:---|:---|:---|---:|---:|
| [`get_gp_snomed()`](https://opencodecounts.net/reference/get_gp_snomed.md) | 2011-12 | 2025-26 | 15 | [0.2.0](https://github.com/bennettoxford/opencodecounts/releases/download/gp-snomed-v0.2.0/gp_snomed.parquet) |
| [`get_hesapc_icd10()`](https://opencodecounts.net/reference/get_hesapc_icd10.md) | 2012-13 | 2025-26 | 14 | [0.2.0](https://github.com/bennettoxford/opencodecounts/releases/download/hesapc-icd10-v0.2.0/hesapc_icd10.parquet) |
| [`get_hesapc_icd10_breakdowns()`](https://opencodecounts.net/reference/get_hesapc_icd10_breakdowns.md) | 2012-13 | 2025-26 | 14 | [0.2.0](https://github.com/bennettoxford/opencodecounts/releases/download/hesapc-icd10-breakdowns-v0.2.0/hesapc_icd10_breakdowns.parquet) |
| [`get_hesapc_opcs4()`](https://opencodecounts.net/reference/get_hesapc_opcs4.md) | 2012-13 | 2025-26 | 14 | [0.2.0](https://github.com/bennettoxford/opencodecounts/releases/download/hesapc-opcs4-v0.2.0/hesapc_opcs4.parquet) |
| [`get_hesapc_opcs4_breakdowns()`](https://opencodecounts.net/reference/get_hesapc_opcs4_breakdowns.md) | 2012-13 | 2025-26 | 14 | [0.2.0](https://github.com/bennettoxford/opencodecounts/releases/download/hesapc-opcs4-breakdowns-v0.2.0/hesapc_opcs4_breakdowns.parquet) |

Table 1: Available datasets in the opencodecounts R package.

## Use the dashboard

Open the dashboard at <https://opencodecounts.net>, or run it locally
with [`run_app()`](https://opencodecounts.net/reference/run_app.md). See
[Use the
dashboard](https://opencodecounts.net/articles/use-dashboard.md) for a
quick tour.

## Use the R package

Install the package from GitHub.

``` r

# install.packages("pak")
pak::pak("bennettoxford/opencodecounts")
```

Load the yearly counts of diagnosis codes (ICD-10) in hospital
admissions.

``` r

library(opencodecounts)

get_hesapc_icd10()
#> # A tibble: 158,849 × 5
#>    start_date end_date   icd10_code description                            usage
#>    <date>     <date>     <chr>      <chr>                                  <int>
#>  1 2025-04-01 2026-03-31 A000       Cholera due to Vibrio cholerae 01, bi…     4
#>  2 2025-04-01 2026-03-31 A001       Cholera due to Vibrio cholerae 01, bi…     2
#>  3 2025-04-01 2026-03-31 A009       Cholera, unspecified                      31
#>  4 2025-04-01 2026-03-31 A010       Typhoid fever                            836
#>  5 2025-04-01 2026-03-31 A011       Paratyphoid fever A                      112
#>  6 2025-04-01 2026-03-31 A012       Paratyphoid fever B                       13
#>  7 2025-04-01 2026-03-31 A013       Paratyphoid fever C                        1
#>  8 2025-04-01 2026-03-31 A014       Paratyphoid fever, unspecified            48
#>  9 2025-04-01 2026-03-31 A020       Salmonella enteritis                    2789
#> 10 2025-04-01 2026-03-31 A021       Salmonella sepsis                        436
#> # ℹ 158,839 more rows
```

Files are stored locally after the first download. Set the data version
to keep your analysis reproducible:

``` r

available_versions("hesapc_icd10")
#> [1] "0.2.0" "0.1.0"

df_hesapc_icd10 <- get_hesapc_icd10(version = "0.2.0")
```

## Next steps

Datasets:

- [Primary care (SNOMED
  CT)](https://opencodecounts.net/articles/gp-snomed.md)
- [Hospital admissions, diagnoses
  (ICD-10)](https://opencodecounts.net/articles/hesapc-icd10.md)
- [Hospital admissions, procedures
  (OPCS-4)](https://opencodecounts.net/articles/hesapc-opcs4.md)

How-to guides:

- [Use the
  dashboard](https://opencodecounts.net/articles/use-dashboard.md)
- [Analyse code usage
  trends](https://opencodecounts.net/articles/code-usage-trends.md)
- [Analyse hospital admissions
  breakdowns](https://opencodecounts.net/articles/hospital-admissions-breakdowns.md)
- [Extract semantic tags from SNOMED CT
  descriptions](https://opencodecounts.net/articles/semantic-tags.md)
