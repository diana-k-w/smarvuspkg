# Find columns by keyword

Find columns by keyword

## Usage

``` r
find_columns(data, keyword)
```

## Arguments

- data:

  Returns the names of the columns whose name contains a keyword. The
  search ignores upper and lower case.

- keyword:

  A word or part of a word to look for in the column names.

## Value

A character vector of matching column names.

## Examples

``` r
df <- data.frame(stats_anxiety_1 = 1, stats_anxiety_2 = 2, age = 3)
find_columns(df, "anxiety")
#> [1] "stats_anxiety_1" "stats_anxiety_2"
```
