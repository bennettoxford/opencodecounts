# App title for the top bar, only on the beta app

The main app has no title, so it has no top bar.

## Usage

``` r
app_title(channel = get_app_channel())
```

## Arguments

- channel:

  String, "main" or "beta"

## Value

A title with a red "Beta" badge, or `NULL` on the main app
