# Post hoc comparisons

Compares every pair of groups after an ANOVA, using Tukey's test or a
p-value adjustment such as Bonferroni.

## Usage

``` r
test_posthoc(data, var, group, method = "tukey")
```

## Arguments

- data:

  A data frame.

- var:

  Name of the numeric column, as a string.

- group:

  Name of the column with the groups, as a string.

- method:

  `"tukey"` (the default), or an adjustment method accepted by
  [`stats::pairwise.t.test()`](https://rdrr.io/r/stats/pairwise.t.test.html),
  such as `"bonferroni"` or `"holm"`.

## Value

The pairwise comparison results.

## Examples

``` r
test_posthoc(iris, "Sepal.Length", "Species")
#>   Tukey multiple comparisons of means
#>     95% family-wise confidence level
#> 
#> Fit: aov(formula = f, data = data)
#> 
#> $`factor(Species)`
#>                       diff       lwr       upr p adj
#> versicolor-setosa    0.930 0.6862273 1.1737727     0
#> virginica-setosa     1.582 1.3382273 1.8257727     0
#> virginica-versicolor 0.652 0.4082273 0.8957727     0
#> 
test_posthoc(iris, "Sepal.Length", "Species", method = "bonferroni")
#> 
#>  Pairwise comparisons using t tests with pooled SD 
#> 
#> data:  data[[var]] and data[[group]] 
#> 
#>            setosa  versicolor
#> versicolor 2.6e-15 -         
#> virginica  < 2e-16 8.3e-09   
#> 
#> P value adjustment method: bonferroni 
```
