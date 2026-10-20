# Count missing values

Counts how many values are missing (NA) in each column, and what
percentage of rows that is.

## Usage

``` r
count_missing(data)
```

## Arguments

- data:

  A data frame.

## Value

A data frame with one row per column (`column`, `n_missing`,
`percent_missing`), sorted from most to least missing.

## Examples

``` r
df <- data.frame(a = c(1, NA, 3), b = c(NA, NA, 3))
count_missing(df)
#>   column n_missing percent_missing
#> 2      b         2            66.7
#> 1      a         1            33.3
```
