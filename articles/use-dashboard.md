# Use the dashboard

## Overview

Use the dashboard to search clinical codes and see how often they are
used in England. Open it at <https://opencodecounts.net>, or run it
locally with
[`run_app()`](https://opencodecounts.net/reference/run_app.md).
Breakdowns of hospital admissions data by position, sex, and age group
are only available in the R package, see [Analyse hospital admissions
breakdowns](https://opencodecounts.net/articles/hospital-admissions-breakdowns.md).

## Step 1: Select data

Pick a dataset and date range in the sidebar. The datasets are:

- Primary care (SNOMED CT)
- Hospital admissions, diagnoses (ICD-10)
- Hospital admissions, procedures (OPCS-4)

![Screenshot of the dashboard with the Select data panel highlighted,
which has options for the dataset and the date
range.](img/shiny_app_datasets.png)

Figure 1: Select dataset for analysis.

## Step 2: Select codes

There are three ways to select codes:

1.  Search by code, start typing and pick from the suggestions
2.  Search by description, use `|` to combine terms, e.g.,
    `diabetes|diabetic`
3.  Load a codelist with its URL from
    [OpenCodelists.org](https://www.opencodelists.org/)

![Screenshot of the dashboard with the Select codes panel highlighted
and a search for the description
anxiety.](img/shiny_app_search_description.png)

Figure 2: Search codes by specific code or description.

![Screenshot of the dashboard with an OpenCodelists URL in the Load
OpenCodelist tab.](img/shiny_app_load_codelist.png)

Figure 3: Select codes by loading codelist.

## Step 3: Review your results

The results are in three tabs:

**Trends over time** shows the yearly usage. Hover over a point for
details. Turn on “Show individual codes” to see one line for each code,
for up to 500 codes.

![Screenshot of the Trends over time tab, a line chart with one line for
each selected code and details for one data
point.](img/shiny_app_trends.png)

Figure 4: Main page showing *Trends over time*.

**Usage table** shows how often each selected code was used across all
years, and its percentage of the total.

![Screenshot of the Usage table tab, a table with the code, description,
usage, and percentage of each selected
code.](img/shiny_app_usage_table.png)

Figure 5: Main page showing *Usage table*.

**Selected codes** lists each code with its description and whether
usage data is available. Download the list as a CSV file to use in your
research or upload to
[OpenCodelists.org](https://www.opencodelists.org/).

![Screenshot of the Selected codes tab, a table with each code, its
description, and whether usage data is
available.](img/shiny_app_selected_codes.png)

Figure 6: Main page showing *Selected codes*.

## Share a link to your selection

Copy the URL from the address bar to share your selection. You can also
write a link yourself with these parameters.

| Parameter | Example | Selects |
|:---|:---|:---|
| `dataset` | `snomedct`, `icd10`, or `opcs4` | The dataset |
| `codelist` | `opensafely/anxiety-disorders/6aef605a` | A codelist from [OpenCodelists.org](https://www.opencodelists.org/), by its slug or full URL |
| `codes` | `F411,F329` | Specific codes, separated by commas |
| `description` | `anxiety%7Cpanic` | A description search. `%7C` is the URL code for the pipe character |
| `pattern` | `F4` | An ICD-10 or OPCS-4 category |
| `from`, `to` | `2014-15`, `2019-20` | The first and last reporting year of the date range |

Table 1: Parameters for links to a selection in the dashboard.

For example,
`?dataset=snomedct&codelist=opensafely/anxiety-disorders/6aef605a` opens
the app with this codelist loaded. Add `dataset` when you link to a
codelist, because the app does not switch the dataset for you. A
codelist replaces `codes`, `description`, and `pattern`. The app ignores
values it does not recognise.

Reporting years are labelled as in the NHS England publications. For
primary care data (SNOMED CT), `2014-15` runs from 1 August 2014 to 31
July 2015. For hospital admissions data (ICD-10 and OPCS-4), it runs
from 1 April 2014 to 31 March 2015.

## Find more information

The “More” tab links to the R package documentation.

![Screenshot of the More tab in the sidebar, with information about the
dashboard and links to the how-to guides.](img/shiny_app_more.png)

Figure 7: Tab with links to more documentation.
