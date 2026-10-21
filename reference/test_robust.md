# Robust linear regression

Fits a linear regression that is less affected by outliers, using
[`robustbase::lmrob()`](https://R-forge.R-project.org/R/?group_id=59/reference/lmrob.html).

## Usage

``` r
test_robust(data, outcome, predictors)
```

## Arguments

- data:

  A data frame.

- outcome:

  Name of the outcome column, as a string.

- predictors:

  Names of the predictor columns, as a character vector.

## Value

The summary or the robust model.

## Examples

``` r
test_robust(mtcars, "mpg", c("wt", "hp"))
#> 
#> Call:
#> robustbase::lmrob(formula = f, data = data)
#>  \--> method = "MM"
#> Residuals:
#>     Min      1Q  Median      3Q     Max 
#> -3.6953 -1.3008  0.1276  1.2693  6.3125 
#> 
#> Coefficients:
#>              Estimate Std. Error t value Pr(>|t|)    
#> (Intercept) 36.586619   2.239143  16.340 3.63e-16 ***
#> wt          -3.846535   0.678522  -5.669 3.96e-06 ***
#> hp          -0.029857   0.006697  -4.458 0.000114 ***
#> ---
#> Signif. codes:  0 ‘***’ 0.001 ‘**’ 0.01 ‘*’ 0.05 ‘.’ 0.1 ‘ ’ 1
#> 
#> Robust residual standard error: 2.315 
#> Multiple R-squared:  0.8262, Adjusted R-squared:  0.8142 
#> Convergence in 13 IRWLS iterations
#> 
#> Robustness weights: 
#>  2 weights are ~= 1. The remaining 30 ones are summarized as
#>    Min. 1st Qu.  Median    Mean 3rd Qu.    Max. 
#>  0.4373  0.8939  0.9608  0.8991  0.9821  0.9978 
#> Algorithmic parameters: 
#>        tuning.chi                bb        tuning.psi        refine.tol 
#>         1.548e+00         5.000e-01         4.685e+00         1.000e-07 
#>           rel.tol         scale.tol         solve.tol          zero.tol 
#>         1.000e-07         1.000e-10         1.000e-07         1.000e-10 
#>       eps.outlier             eps.x warn.limit.reject warn.limit.meanrw 
#>         3.125e-03         6.094e-10         5.000e-01         5.000e-01 
#>      nResample         max.it       best.r.s       k.fast.s          k.max 
#>            500             50              2              1            200 
#>    maxit.scale      trace.lev            mts     compute.rd fast.s.large.n 
#>            200              0           1000              0           2000 
#>                   psi           subsampling                   cov 
#>            "bisquare"         "nonsingular"         ".vcov.avar1" 
#> compute.outlier.stats 
#>                  "SM" 
#> seed : int(0) 
```
