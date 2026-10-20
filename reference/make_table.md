# Make a nicely formatted table

Formats a data frame as a clean table using
[`knitr::kable()`](https://rdrr.io/pkg/knitr/man/kable.html).

## Usage

``` r
make_table(x, caption = NULL, digits = 2)
```

## Arguments

- x:

  A data frame, such as the output of
  [`freq_table()`](https://diana-k-w.github.io/smarvuspkg/reference/freq_table.md).

- caption:

  Optional title shown above the table.

- digits:

  Number of decimal places for numbers. Default is 2.

## Value

A formatted table.

## Examples

``` r
df <- data.frame(answer = c("Yes", "No", "Yes", "Yes"))
make_table(freq_table(df, "answer"), caption = "Answers")
#> 
#> 
#> Table: Answers
#> 
#> |level |  n| percent|
#> |:-----|--:|-------:|
#> |No    |  1|      25|
#> |Yes   |  3|      75|
```
