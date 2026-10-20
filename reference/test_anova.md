# One-way ANOVA

Tests whether the mean of a variable differs across three or more
groups.

## Usage

``` r
test_anova(data, var, group)
```

## Arguments

- data:

  A data frame.

- var:

  Name of the numeric column, as a string.

- group:

  Name of the column with the groups, as a string.

## Value

The ANOVA table, from
[`stats::aov()`](https://rdrr.io/r/stats/aov.html).

## Examples

``` r
test_anova(iris, "Sepal.Length", "Species")
#>                  Df Sum Sq Mean Sq F value Pr(>F)    
#> factor(Species)   2  63.21  31.606   119.3 <2e-16 ***
#> Residuals       147  38.96   0.265                   
#> ---
#> Signif. codes:  0 ‘***’ 0.001 ‘**’ 0.01 ‘*’ 0.05 ‘.’ 0.1 ‘ ’ 1
```
