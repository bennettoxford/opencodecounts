# Primary care (SNOMED CT)

``` r

library(opencodecounts)
library(dplyr)
```

[`get_gp_snomed()`](https://opencodecounts.net/reference/get_gp_snomed.md)
returns the yearly SNOMED CT code usage in primary care (general
practice) in England, from August 2011.

## Dataset description

SNOMED CT is the world’s most comprehensive clinical terminology system,
encoding clinical findings, observations, anatomical terms, disease
causes, products and procedures. In England, the SNOMED CT UK edition
has been used in general practices since 2019, and contains 357,000
globally common codes, alongside a UK-specific extension for local
screening procedures and products. In most cases, the information coded
prior to 2019 has been translated to SNOMED CT.

The annual code usage is
[published](https://digital.nhs.uk/data-and-information/publications/statistical/mi-snomed-code-usage-in-primary-care)
every October by NHS England, covering the preceding August to July. The
data covered almost 63.7 million patient records across 6,565 providers
in 2025/26, compared with almost 55.8 million patient records in
2018/19. The annual usage count reflects how many times each listed
SNOMED code was added to a GP patient record in England in a given year.
The counts are rounded to the nearest 10, while counts between 1 and 4
are withheld and shown as `5` in this package. The codes with no usage
are excluded.

See
[`?get_gp_snomed`](https://opencodecounts.net/reference/get_gp_snomed.md)
for a description of each column.

``` r

get_gp_snomed()
#> # A tibble: 1,857,443 × 7
#>    start_date end_date   snomed_code      description      usage active_at_start
#>    <date>     <date>     <chr>            <chr>            <int> <lgl>          
#>  1 2025-08-01 2026-07-31 279991000000102  Short message … 4.41e8 TRUE           
#>  2 2025-08-01 2026-07-31 184103008        Patient teleph… 2.91e8 TRUE           
#>  3 2025-08-01 2026-07-31 423876004        Clinical docum… 9.45e7 TRUE           
#>  4 2025-08-01 2026-07-31 1068881000000101 eConsultation … 9.40e7 TRUE           
#>  5 2025-08-01 2026-07-31 72313002         Systolic arter… 7.14e7 TRUE           
#>  6 2025-08-01 2026-07-31 1091811000000102 Diastolic arte… 7.13e7 TRUE           
#>  7 2025-08-01 2026-07-31 60621009         Body mass inde… 5.33e7 TRUE           
#>  8 2025-08-01 2026-07-31 27113001         Body weight (o… 5.27e7 TRUE           
#>  9 2025-08-01 2026-07-31 1000731000000107 Serum creatini… 5.26e7 TRUE           
#> 10 2025-08-01 2026-07-31 1000661000000107 Serum sodium l… 5.06e7 TRUE           
#> # ℹ 1,857,433 more rows
#> # ℹ 1 more variable: active_at_end <lgl>
```

## Example

These are the five most used codes in the latest reporting year:

``` r

get_gp_snomed() |>
  filter(start_date == max(start_date)) |>
  slice_max(usage, n = 5) |>
  select(snomed_code, description, usage)
#> # A tibble: 5 × 3
#>   snomed_code      description                                             usage
#>   <chr>            <chr>                                                   <int>
#> 1 279991000000102  Short message service text message sent to patient (p… 4.41e8
#> 2 184103008        Patient telephone number (observable entity)           2.91e8
#> 3 423876004        Clinical document (record artifact)                    9.45e7
#> 4 1068881000000101 eConsultation via online application (procedure)       9.40e7
#> 5 72313002         Systolic arterial pressure (observable entity)         7.14e7
```

## Notes

- Code usage counts how often a code was recorded. Do not read it as
  incidence, prevalence or healthcare utilisation.
- Payment rules affect coding. When the [Quality and Outcomes
  Framework](https://digital.nhs.uk/data-and-information/data-tools-and-services/data-services/general-practice-data-hub/quality-outcomes-framework-qof)
  changes which codes count towards payments, the use of those codes can
  change sharply.
- Each reporting year runs from 1 August to 31 July. The hospital
  datasets run from 1 April to 31 March.
- This is only a selection of the full dataset published by NHS England.
  See
  [`data-raw/gp_snomed.R`](https://github.com/bennettoxford/opencodecounts/blob/main/data-raw/gp_snomed.R)
  for the data pre-processing.

## Resources

- [SNOMED code usage in primary
  care](https://digital.nhs.uk/data-and-information/publications/statistical/mi-snomed-code-usage-in-primary-care)
  with the raw data for each reporting year
- [SNOMED
  CT](https://www.england.nhs.uk/digitaltechnology/digital-primary-care/snomed-ct/)
  in primary care
