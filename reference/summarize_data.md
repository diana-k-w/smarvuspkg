# Summarize a numeric variable

Calculates the number of answers, mean, median, and standard deviation
of a numeric variable. Missing values are ignored.

## Usage

``` r
summarize_data(x)
```

## Arguments

- x:

  A numeric vector.

## Value

A named vector with `n`, `mean`, `median`, and `sd`.

## Examples

``` r
summarize_data(c(1, 2, 3, 4, NA))
#>        n     mean   median       sd 
#> 4.000000 2.500000 2.500000 1.290994 
```
