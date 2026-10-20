# Two-way factorial ANOVA

Tests the effect of two factors and their interaction on a numeric
variable, using Type III sums of squares with sum-to-zero contrasts.

## Usage

``` r
test_factorial(data, var, factor1, factor2)
```

## Arguments

- data:

  A data frame.

- var:

  Name of the numeric column, as a string.

- factor1:

  Name of the first factor column, as a string.

- factor2:

  Name of the second factor column, as a string.

## Value

A Type III ANOVA table, from
[`car::Anova()`](https://rdrr.io/pkg/car/man/Anova.html).

## Examples

``` r
test_factorial(mtcars, "mpg", "cyl", "am")
#> Anova Table (Type III tests)
#> 
#> Response: mpg
#>             Sum Sq Df  F value    Pr(>F)    
#> (Intercept) 9027.2  1 981.7986 < 2.2e-16 ***
#> cyl          410.5  2  22.3210 2.274e-06 ***
#> am            29.9  1   3.2484    0.0831 .  
#> cyl:am        25.4  2   1.3832    0.2686    
#> Residuals    239.1 26                       
#> ---
#> Signif. codes:  0 ‘***’ 0.001 ‘**’ 0.01 ‘*’ 0.05 ‘.’ 0.1 ‘ ’ 1
```
