# Hospital admissions, procedures (OPCS-4)

``` r

library(opencodecounts)
library(dplyr)
```

[`get_hesapc_opcs4()`](https://opencodecounts.net/reference/get_hesapc_opcs4.md)
returns the yearly procedure (OPCS-4) code usage in Hospital Episode
Statistics Admitted Patient Care (HES-APC) in England, from April 2012.
[`get_hesapc_opcs4_breakdowns()`](https://opencodecounts.net/reference/get_hesapc_opcs4_breakdowns.md)
splits the same counts by position, sex and age.

## Dataset description

OPCS-4 consists of 11,500 four-character alphanumeric codes and was
developed by NHS Digital for recording procedures. Similarly to ICD-10,
it determines financial reimbursement for admitted patient care in all
NHS-commissioned acute hospitals in England and is published in annual
April to March intervals by NHS England as the Admitted Patient Care
Activity of the Hospital Episode Statistics
([HES-APC](https://digital.nhs.uk/data-and-information/publications/statistical/hospital-admitted-patient-care-activity)).

Activity in HES-APC is captured in episodes of care under one
consultant, known as Finished Consultant Episodes (FCEs). Each FCE can
be assigned up to 24 procedures (OPCS-4 codes). The usage count for the
OPCS-4 codes equals the number of times each 4-character OPCS-4 code is
listed across all FCEs in a given year. This means that unlike
diagnoses, a procedure can be counted multiple times within one FCE. The
counts in HES-APC are not rounded and codes with no usage are excluded.

See
[`?get_hesapc_opcs4`](https://opencodecounts.net/reference/get_hesapc_opcs4.md)
for a description of each column.

``` r

get_hesapc_opcs4()
#> ℹ Downloading "hesapc_opcs4" (v0.2.0)
#> ✔ Downloading "hesapc_opcs4" (v0.2.0) [170ms]
#> 
#> # A tibble: 125,925 × 5
#>    start_date end_date   opcs4_code description                            usage
#>    <date>     <date>     <chr>      <chr>                                  <int>
#>  1 2025-04-01 2026-03-31 A011       Hemispherectomy                           15
#>  2 2025-04-01 2026-03-31 A012       Total lobectomy of brain                  33
#>  3 2025-04-01 2026-03-31 A013       Partial lobectomy of brain                98
#>  4 2025-04-01 2026-03-31 A018       Other specified major excision of tis…    32
#>  5 2025-04-01 2026-03-31 A019       Unspecified major excision of tissue …     1
#>  6 2025-04-01 2026-03-31 A021       Excision of lesion of tissue of front…  1446
#>  7 2025-04-01 2026-03-31 A022       Excision of lesion of tissue of tempo…  1063
#>  8 2025-04-01 2026-03-31 A023       Excision of lesion of tissue of parie…   723
#>  9 2025-04-01 2026-03-31 A024       Excision of lesion of tissue of occip…   252
#> 10 2025-04-01 2026-03-31 A025       Excision of lesion of tissue of cereb…   638
#> # ℹ 125,915 more rows
```

## Breakdowns

[`get_hesapc_opcs4_breakdowns()`](https://opencodecounts.net/reference/get_hesapc_opcs4_breakdowns.md)
has one row for each code, reporting year and breakdown. The `breakdown`
column has three types of breakdown:

- **Position**: `all_procedures` is the total count, and
  `main_procedure` only counts the main position
- **Sex**: `male`, `female` and `gender_unknown`
- **Age**: mostly 5-year age groups, from `age_0` to `age_90plus`

``` r

breakdowns <- get_hesapc_opcs4_breakdowns()
#> ℹ Downloading "hesapc_opcs4_breakdowns" (v0.2.0)
#> ✔ Downloading "hesapc_opcs4_breakdowns" (v0.2.0) [146ms]
#> 

unique(breakdowns$breakdown)
#>  [1] "all_procedures" "main_procedure" "male"           "female"        
#>  [5] "gender_unknown" "age_0"          "age_1_4"        "age_5_9"       
#>  [9] "age_10_14"      "age_15"         "age_16"         "age_17"        
#> [13] "age_18"         "age_19"         "age_20_24"      "age_25_29"     
#> [17] "age_30_34"      "age_35_39"      "age_40_44"      "age_45_49"     
#> [21] "age_50_54"      "age_55_59"      "age_60_64"      "age_65_69"     
#> [25] "age_70_74"      "age_75_79"      "age_80_84"      "age_85_89"     
#> [29] "age_90plus"
```

Each type covers the same records, so do not add up counts from
different types. See
[`vignette("how-to-use-breakdowns")`](https://opencodecounts.net/articles/how-to-use-breakdowns.md)
for worked examples.

## Example

These are the five most used codes in the latest reporting year:

``` r

get_hesapc_opcs4() |>
  filter(start_date == max(start_date)) |>
  slice_max(usage, n = 5) |>
  select(opcs4_code, description, usage)
#> # A tibble: 5 × 3
#>   opcs4_code description                                    usage
#>   <chr>      <chr>                                          <int>
#> 1 Z942       Right sided operation                        2322255
#> 2 Z943       Left sided operation                         2200194
#> 3 Y981       Radiology of one body area (or < 20 minutes) 2175294
#> 4 Y973       Radiology with post contrast                 1080111
#> 5 U212       Computed tomography NEC                       962931
```

## Notes

- Code usage counts how often a code was recorded. Do not read it as
  incidence, prevalence or healthcare utilisation.
- Payment rules affect coding. Hospital payments did not depend on
  coding in the financial year 2020-21, because of the COVID-19
  pandemic. Counts for that year do not reflect the volume of hospital
  activity.
- Each reporting year runs from 1 April to 31 March. The primary care
  dataset runs from 1 August to 31 July.
- Three total counts in 2014-15 are not published.
  [`get_hesapc_opcs4()`](https://opencodecounts.net/reference/get_hesapc_opcs4.md)
  shows them as `5`.
- In the breakdowns, counts that are not published are `NA`. In 2016-17
  this includes zeros, so more than a third of the counts are `NA`.
  Other years have zeros and few `NA` values.
- This is only a selection of the full dataset published by NHS England.
  See
  [`data-raw/hesapc_opcs4.R`](https://github.com/bennettoxford/opencodecounts/blob/main/data-raw/hesapc_opcs4.R)
  for the data pre-processing.

## Resources

- [Hospital Admitted Patient Care
  Activity](https://digital.nhs.uk/data-and-information/publications/statistical/hospital-admitted-patient-care-activity)
  with the raw data for each reporting year
- [OPCS-4](https://digital.nhs.uk/developer/guides-and-documentation/building-healthcare-software/clinical-coding-classifications-and-terminology#opcs-4)
  in the NHS England guide to clinical classifications
