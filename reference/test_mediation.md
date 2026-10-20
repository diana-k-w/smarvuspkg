# Mediation analysis

Tests whether a mediator explains the effect of a predictor on an
outcome, using three regressions.

## Usage

``` r
test_mediation(data, x, m, y)
```

## Arguments

- data:

  The data frame.

- x:

  Name of the predictor column, as a string.

- m:

  Name of the mediator column, as a string.

- y:

  Name of the outcome column, as a string.

## Value

A list of three model summaries: `total` (x predicting y), `path a` (x
predicting m) and `path b` (x and m predicting y). Respondents with
missing values on any of the three variables are left out.

## Examples

``` r
test_mediation(mtcars, "wt", "hp", "mpg")
#> $total
#> 
#> Call:
#> lm(formula = as.formula(paste(y, "~", x)), data = data)
#> 
#> Residuals:
#>     Min      1Q  Median      3Q     Max 
#> -4.5432 -2.3647 -0.1252  1.4096  6.8727 
#> 
#> Coefficients:
#>             Estimate Std. Error t value Pr(>|t|)    
#> (Intercept)  37.2851     1.8776  19.858  < 2e-16 ***
#> wt           -5.3445     0.5591  -9.559 1.29e-10 ***
#> ---
#> Signif. codes:  0 ‘***’ 0.001 ‘**’ 0.01 ‘*’ 0.05 ‘.’ 0.1 ‘ ’ 1
#> 
#> Residual standard error: 3.046 on 30 degrees of freedom
#> Multiple R-squared:  0.7528, Adjusted R-squared:  0.7446 
#> F-statistic: 91.38 on 1 and 30 DF,  p-value: 1.294e-10
#> 
#> 
#> $path_a
#> 
#> Call:
#> lm(formula = as.formula(paste(m, "~", x)), data = data)
#> 
#> Residuals:
#>     Min      1Q  Median      3Q     Max 
#> -83.430 -33.596 -13.587   7.913 172.030 
#> 
#> Coefficients:
#>             Estimate Std. Error t value Pr(>|t|)    
#> (Intercept)   -1.821     32.325  -0.056    0.955    
#> wt            46.160      9.625   4.796 4.15e-05 ***
#> ---
#> Signif. codes:  0 ‘***’ 0.001 ‘**’ 0.01 ‘*’ 0.05 ‘.’ 0.1 ‘ ’ 1
#> 
#> Residual standard error: 52.44 on 30 degrees of freedom
#> Multiple R-squared:  0.4339, Adjusted R-squared:  0.4151 
#> F-statistic:    23 on 1 and 30 DF,  p-value: 4.146e-05
#> 
#> 
#> $path_b
#> 
#> Call:
#> lm(formula = as.formula(paste(y, "~", x, "+", m)), data = data)
#> 
#> Residuals:
#>    Min     1Q Median     3Q    Max 
#> -3.941 -1.600 -0.182  1.050  5.854 
#> 
#> Coefficients:
#>             Estimate Std. Error t value Pr(>|t|)    
#> (Intercept) 37.22727    1.59879  23.285  < 2e-16 ***
#> wt          -3.87783    0.63273  -6.129 1.12e-06 ***
#> hp          -0.03177    0.00903  -3.519  0.00145 ** 
#> ---
#> Signif. codes:  0 ‘***’ 0.001 ‘**’ 0.01 ‘*’ 0.05 ‘.’ 0.1 ‘ ’ 1
#> 
#> Residual standard error: 2.593 on 29 degrees of freedom
#> Multiple R-squared:  0.8268, Adjusted R-squared:  0.8148 
#> F-statistic: 69.21 on 2 and 29 DF,  p-value: 9.109e-12
#> 
#> 
```
