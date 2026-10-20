# Independent-samples t-test

Compares the mean of a variable between two groups.

## Usage

``` r
test_t(data, var, group)
```

## Arguments

- data:

  A data frame.

- var:

  Name of the numeric column to compare, as a string.

- group:

  Name of the column with the two groups, as a string.

## Value

The t-test result, as returned by
[`stats::t.test()`](https://rdrr.io/r/stats/t.test.html).

## Examples

``` r
test_t(mtcars, "mpg", "am")
#> 
#>  Welch Two Sample t-test
#> 
#> data:  mpg by am
#> t = -3.7671, df = 18.332, p-value = 0.001374
#> alternative hypothesis: true difference in means between group 0 and group 1 is not equal to 0
#> 95 percent confidence interval:
#>  -11.280194  -3.209684
#> sample estimates:
#> mean in group 0 mean in group 1 
#>        17.14737        24.39231 
#> 
```
