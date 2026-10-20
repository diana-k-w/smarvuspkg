# Chi-squared test

With one variable, tests whether answers are spread evenly across
categories (goodness of fit). With two variables, tests whether they are
related (independence).

## Usage

``` r
test_chisq(data, var1, var2 = NULL)
```

## Arguments

- data:

  A data frame.

- var1:

  Name of the first categorical column, as a string.

- var2:

  Optional name of a second categorical column, as a string.

## Value

The test result, from
[`stats::chisq.test()`](https://rdrr.io/r/stats/chisq.test.html).

## Examples

``` r
df <- data.frame(
group = c(rep("A", 30), rep("B", 30)),
answer = c(rep("Yes", 20), rep("No", 10), rep("Yes", 10), rep("No", 20))
)
test_chisq(df, "answer")
#> 
#>  Chi-squared test for given probabilities
#> 
#> data:  table(data[[var1]])
#> X-squared = 0, df = 1, p-value = 1
#> 
test_chisq(df, "group", "answer")
#> 
#>  Pearson's Chi-squared test with Yates' continuity correction
#> 
#> data:  table(data[[var1]], data[[var2]])
#> X-squared = 5.4, df = 1, p-value = 0.02014
#> 
```
