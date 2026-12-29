# Get started

OpenCodeCounts shows how often clinical codes are used in England each
year. It covers SNOMED CT codes in general practice and ICD-10 and
OPCS-4 codes in hospital admissions. The data comes from NHS England.

## Use the dashboard

Open the [dashboard](https://opencodecounts.net/) in your browser. You
do not need to install anything. [How to use the Shiny
app](https://opencodecounts.net/articles/how-to-use-shiny-app.md)
explains each part of it.

## Use the R package

Install the package from GitHub.

``` r

# install.packages("pak")
pak::pak("bennettoxford/opencodecounts")
```

Load the yearly counts of ICD-10 codes in hospital admissions.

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

## Next steps

- [How to use the R
  package](https://opencodecounts.net/articles/how-to-use-R-pkg.md)
- [Available
  datasets](https://opencodecounts.net/articles/available-datasets.md)
- [Function reference](https://opencodecounts.net/reference/index.md)
