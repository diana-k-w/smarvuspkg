# Paired-samples t-test

Compares the mean of two variables measured on the same respondents.

## Usage

``` r
test_t_paired(data, var1, var2)
```

## Arguments

- data:

  A data frame.

- var1:

  Name of the first numeric column, as a string.

- var2:

  Name of the second numeric column, as a string.

## Value

The t-test result, as returned by
[`stats::t.test()`](https://rdrr.io/r/stats/t.test.html).

## Examples

``` r
df <- data.frame(before = c(5, 6, 7, 8, 9), after = c(6, 7, 9, 8, 11))
test_t_paired(df, "before", "after")
#> 
#>  Paired t-test
#> 
#> data:  data[[var1]] and data[[var2]]
#> t = -3.2071, df = 4, p-value = 0.03268
#> alternative hypothesis: true mean difference is not equal to 0
#> 95 percent confidence interval:
#>  -2.2388506 -0.1611494
#> sample estimates:
#> mean difference 
#>            -1.2 
#> 
```
