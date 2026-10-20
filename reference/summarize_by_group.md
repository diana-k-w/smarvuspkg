# Summarize a variable by group

Summarize a variable by group

## Usage

``` r
summarize_by_group(data, var, group)
```

## Arguments

- data:

  A data frame.

- var:

  Name of the numeric column to summarize, as a string.

- group:

  Name of the column that defines the groups, as a string.

## Value

A data frame with one row per group and the columns `n`, `mean`,
`median`, `sd`.

## Examples

``` r
df <- data.frame(score = c(1, 2, 3, 4), group = c("a", "a", "b", "b"))
summarize_by_group(df, "score", "group")
#>   group n mean median        sd
#> 1     a 2  1.5    1.5 0.7071068
#> 2     b 2  3.5    3.5 0.7071068
```
