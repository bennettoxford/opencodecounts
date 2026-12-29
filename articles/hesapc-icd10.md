# Hospital admissions, diagnoses (ICD-10)

``` r

library(opencodecounts)
library(dplyr)
```

[`get_hesapc_icd10()`](https://opencodecounts.net/reference/get_hesapc_icd10.md)
returns the yearly diagnosis (ICD-10) code usage in Hospital Episode
Statistics Admitted Patient Care (HES-APC) in England, from April 2012.
[`get_hesapc_icd10_breakdowns()`](https://opencodecounts.net/reference/get_hesapc_icd10_breakdowns.md)
splits the same counts by position, sex and age.

## Dataset description

ICD-10 is a global classification system, containing 18,000 diagnoses
coded as four or five-character alphanumeric codes. It is used to
determine financial reimbursement for admitted patient care in all
NHS-commissioned acute hospitals in England. The coding data submitted
by the hospitals is aggregated and published openly by NHS England as
the Admitted Patient Care Activity of the Hospital Episode Statistics
([HES-APC](https://digital.nhs.uk/data-and-information/publications/statistical/hospital-admitted-patient-care-activity)).
It is released in annual intervals, covering April to March. Hospital
Episode Statistics also include information on the emergency, outpatient
and critical care, which is separate from the Admitted Patient Care
activity presented in *opencodecounts*.

Activity in HES-APC is captured in episodes of care under one
consultant, known as Finished Consultant Episodes (FCEs). Each FCE can
be assigned up to 20 clinical diagnoses (ICD-10 codes). The usage count
for ICD-10 codes equals the number of FCEs with a specific
four-character ICD-10 code recorded in any diagnostic position. This
means that each diagnosis can be counted only once per FCE. The counts
in HES-APC are not rounded and codes with no usage are excluded.

See
[`?get_hesapc_icd10`](https://opencodecounts.net/reference/get_hesapc_icd10.md)
for a description of each column.

``` r

get_hesapc_icd10()
#> ℹ Downloading "hesapc_icd10" (v0.2.0)
#> ✔ Downloading "hesapc_icd10" (v0.2.0) [197ms]
#> 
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

## Breakdowns

[`get_hesapc_icd10_breakdowns()`](https://opencodecounts.net/reference/get_hesapc_icd10_breakdowns.md)
has one row for each code, reporting year and breakdown. The `breakdown`
column has three types of breakdown:

- **Position**: `all_diagnoses` is the total count, and `main_diagnosis`
  only counts the main position
- **Sex**: `male`, `female` and `gender_unknown`
- **Age**: mostly 5-year age groups, from `age_0` to `age_90plus`

``` r

breakdowns <- get_hesapc_icd10_breakdowns()
#> ℹ Downloading "hesapc_icd10_breakdowns" (v0.2.0)
#> ✔ Downloading "hesapc_icd10_breakdowns" (v0.2.0) [157ms]
#> 

unique(breakdowns$breakdown)
#>  [1] "all_diagnoses"  "main_diagnosis" "male"           "female"        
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

get_hesapc_icd10() |>
  filter(start_date == max(start_date)) |>
  slice_max(usage, n = 5) |>
  select(icd10_code, description, usage)
#> # A tibble: 5 × 3
#>   icd10_code description                                                   usage
#>   <chr>      <chr>                                                         <int>
#> 1 I10X       Essential (primary) hypertension                             7.09e6
#> 2 Z864       Personal history of psychoactive substance abuse             2.77e6
#> 3 E119       Type 2 diabetes mellitus - Without complications             2.61e6
#> 4 Z921       Personal history of long-term (current) use of anticoagulan… 2.27e6
#> 5 J459       Asthma, unspecified                                          2.13e6
```

## Notes

- Code usage counts how often a code was recorded. Do not read it as
  incidence, prevalence or healthcare utilisation.
- Payment rules affect coding. Hospital payments did not depend on
  coding in the financial year 2020-21, because of the COVID-19
  pandemic. Counts for that year do not reflect the volume of hospital
  activity.
- The data starts in April 2012. Before then, only codes in the primary
  position were published, and the counting method was different.
- Each reporting year runs from 1 April to 31 March. The primary care
  dataset runs from 1 August to 31 July.
- A few total counts are not published.
  [`get_hesapc_icd10()`](https://opencodecounts.net/reference/get_hesapc_icd10.md)
  shows them as `5`.
- In the breakdowns, counts that are not published are `NA`. In 2016-17
  this includes zeros, so more than a third of the counts are `NA`.
  Other years have zeros and few `NA` values.
- This is only a selection of the full dataset published by NHS England.
  See
  [`data-raw/hesapc_icd10.R`](https://github.com/bennettoxford/opencodecounts/blob/main/data-raw/hesapc_icd10.R)
  for the data pre-processing.

## Resources

- [Hospital Admitted Patient Care
  Activity](https://digital.nhs.uk/data-and-information/publications/statistical/hospital-admitted-patient-care-activity)
  with the raw data for each reporting year
- [ICD-10](https://digital.nhs.uk/developer/guides-and-documentation/building-healthcare-software/clinical-coding-classifications-and-terminology#icd-10)
  in the NHS England guide to clinical classifications
