# Package index

## Datasets with total counts

- [`get_gp_snomed()`](https://bennettoxford.github.io/opencodecounts/reference/get_gp_snomed.md)
  : Get yearly SNOMED CT code usage in GP electronic health records in
  England
- [`get_hesapc_icd10()`](https://bennettoxford.github.io/opencodecounts/reference/get_hesapc_icd10.md)
  : Get yearly ICD-10 diagnosis code usage from Hospital Episode
  Statistics Admitted Patient Care in England
- [`get_hesapc_opcs4()`](https://bennettoxford.github.io/opencodecounts/reference/get_hesapc_opcs4.md)
  : Get yearly OPCS-4 procedure code usage from Hospital Episode
  Statistics Admitted Patient Care in England

## Datasets with breakdowns

- [`get_hesapc_icd10_breakdowns()`](https://bennettoxford.github.io/opencodecounts/reference/get_hesapc_icd10_breakdowns.md)
  : Get yearly ICD-10 diagnosis code usage breakdowns from Hospital
  Episode Statistics Admitted Patient Care in England
- [`get_hesapc_opcs4_breakdowns()`](https://bennettoxford.github.io/opencodecounts/reference/get_hesapc_opcs4_breakdowns.md)
  : Get yearly OPCS-4 procedure code usage breakdowns from Hospital
  Episode Statistics Admitted Patient Care in England

## Codelists

- [`get_codelist()`](https://bennettoxford.github.io/opencodecounts/reference/get_codelist.md)
  :

  Get codelist from [OpenCodelists](https://www.opencodelists.org)

- [`read_codelists()`](https://bennettoxford.github.io/opencodecounts/reference/read_codelists.md)
  **\[experimental\]** : Read codelists listed in codelists.txt

- [`check_codelists()`](https://bennettoxford.github.io/opencodecounts/reference/check_codelists.md)
  [`check_codelists_dir()`](https://bennettoxford.github.io/opencodecounts/reference/check_codelists.md)
  [`check_codelists_url()`](https://bennettoxford.github.io/opencodecounts/reference/check_codelists.md)
  **\[experimental\]** : Check codelists for inactive SNOMED CT codes
  with usage

## Shiny App

- [`run_app()`](https://bennettoxford.github.io/opencodecounts/reference/run_app.md)
  :

  Run `opencodecounts` [Shiny
  App](https://milanwiedemann-opencodecounts.share.connect.posit.cloud/)
  locally

## Helper functions

- [`extract_semantic_tag()`](https://bennettoxford.github.io/opencodecounts/reference/extract_semantic_tag.md)
  : Extract semantic tag from SNOMED CT description
- [`strip_semantic_tag()`](https://bennettoxford.github.io/opencodecounts/reference/strip_semantic_tag.md)
  : Strip semantic tag from SNOMED CT description

## Cache management

- [`cache_info()`](https://bennettoxford.github.io/opencodecounts/reference/cache_info.md)
  : Display cache information
- [`cache_clear()`](https://bennettoxford.github.io/opencodecounts/reference/cache_clear.md)
  : Clear the cache
- [`available_versions()`](https://bennettoxford.github.io/opencodecounts/reference/available_versions.md)
  : List available versions for a dataset

## Deprecated

Renamed; still work, but use the versions above instead.

- [`get_snomed_usage()`](https://bennettoxford.github.io/opencodecounts/reference/get_snomed_usage.md)
  **\[deprecated\]** : Get yearly SNOMED CT code usage in primary care
  in England
- [`get_icd10_usage()`](https://bennettoxford.github.io/opencodecounts/reference/get_icd10_usage.md)
  **\[deprecated\]** : Get yearly ICD-10 code usage from Hospital
  Admitted Patient Care Activity in England
- [`get_icd10_usage_breakdowns()`](https://bennettoxford.github.io/opencodecounts/reference/get_icd10_usage_breakdowns.md)
  **\[deprecated\]** : Get yearly ICD-10 code usage breakdowns from
  Hospital Admitted Patient Care Activity in England
- [`get_opcs4_usage()`](https://bennettoxford.github.io/opencodecounts/reference/get_opcs4_usage.md)
  **\[deprecated\]** : Get yearly OPCS-4 code usage from Hospital
  Admitted Patient Care Activity in England
- [`get_opcs4_usage_breakdowns()`](https://bennettoxford.github.io/opencodecounts/reference/get_opcs4_usage_breakdowns.md)
  **\[deprecated\]** : Get yearly OPCS-4 code usage breakdowns from
  Hospital Admitted Patient Care Activity in England
