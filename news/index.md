# Changelog

## opencodecounts 0.11.0

### Website

- The website is now at <https://opencodecounts.net> and opens with the
  Shiny app. Links to a selection look like
  `https://opencodecounts.net/?dataset=snomedct&codes=279991000000102`
  ([\#176](https://github.com/bennettoxford/opencodecounts/issues/176))
- The old app page `articles/app.html` is removed
- New “Get started” article
- How-to guides are grouped into Dashboard, Working with R, Datasets and
  Manuscript
- The navbar links to this changelog

## opencodecounts 0.10.0

### Codelist checks (experimental)

These functions and the terminal command are experimental, so their
output may change.

- New
  [`check_codelists()`](https://opencodecounts.net/reference/check_codelists.md)
  finds old or new SNOMED CT codes with GP usage that are linked to
  codes in a codelist but not selected.
- New terminal command `opencodecounts codelists check`. Add `--url` to
  check OpenCodelists URLs

### Shiny app

- Link to a selection in the app with URL parameters,
  e.g. `?dataset=snomedct&codelist=opensafely/anxiety-disorders/6aef605a`.
- URL updates as the selection changes, so it can be shared
  ([\#115](https://github.com/bennettoxford/opencodecounts/issues/115))
- New look for the app with Oxford blue colours

### Bug fixes

- [`get_codelist()`](https://opencodecounts.net/reference/get_codelist.md)
  and
  [`read_codelists()`](https://opencodecounts.net/reference/read_codelists.md)
  read CSV files with an unnamed index column
  ([\#165](https://github.com/bennettoxford/opencodecounts/issues/165))

## opencodecounts 0.9.1

### New data

`get_hesapc_*()` functions now includes 2025-26 (1 August 2025 to 31
July 2026).

## opencodecounts 0.9.0

### New data

[`get_gp_snomed()`](https://opencodecounts.net/reference/get_gp_snomed.md)
now includes 2025-26 (1 August 2025 to 31 July 2026). The dataset
version is now 0.2.0. Use `get_gp_snomed(version = "0.1.0")` for the
previous release.

## opencodecounts 0.8.0

### Renamed dataset accessors

`get_*()` functions are renamed to `<source>_<coding system>`, so the
name says both where the data comes from and what codes it contains:

| Old name | New name |
|----|----|
| [`get_snomed_usage()`](https://opencodecounts.net/reference/get_snomed_usage.md) | [`get_gp_snomed()`](https://opencodecounts.net/reference/get_gp_snomed.md) |
| [`get_icd10_usage()`](https://opencodecounts.net/reference/get_icd10_usage.md) | [`get_hesapc_icd10()`](https://opencodecounts.net/reference/get_hesapc_icd10.md) |
| [`get_icd10_usage_breakdowns()`](https://opencodecounts.net/reference/get_icd10_usage_breakdowns.md) | [`get_hesapc_icd10_breakdowns()`](https://opencodecounts.net/reference/get_hesapc_icd10_breakdowns.md) |
| [`get_opcs4_usage()`](https://opencodecounts.net/reference/get_opcs4_usage.md) | [`get_hesapc_opcs4()`](https://opencodecounts.net/reference/get_hesapc_opcs4.md) |
| [`get_opcs4_usage_breakdowns()`](https://opencodecounts.net/reference/get_opcs4_usage_breakdowns.md) | [`get_hesapc_opcs4_breakdowns()`](https://opencodecounts.net/reference/get_hesapc_opcs4_breakdowns.md) |

Old names still work but warn once per session.
[`available_versions()`](https://opencodecounts.net/reference/available_versions.md)
now takes the new dataset keys (e.g. `"hesapc_icd10"`).

### Messaging

Errors, warnings, and messages now go through
[cli](https://cli.r-lib.org/), with classed conditions for catching
specific errors (e.g. `opencodecounts_error_dataset_not_found`). The
Shiny app is unaffected.

## opencodecounts 0.7.1

- See GitHub releases for changes prior to this file.
