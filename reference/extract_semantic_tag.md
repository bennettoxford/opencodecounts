# Extract semantic tag from SNOMED CT description

Returns the semantic tag from the end of the description

## Usage

``` r
extract_semantic_tag(string)
```

## Arguments

- string:

  String, description of SNOMED CT codes

## Value

Character vector with the semantic tag of each description, `NA` if
there is no tag

## Examples

``` r
extract_semantic_tag("Blood Pressure (observable entity)")
#> [1] "observable entity"
```
