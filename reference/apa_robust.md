# APA write-up for a robust linear regression

Fits a robust linear regression (see
[`test_robust()`](https://diana-k-w.github.io/smarvuspkg/reference/test_robust.md))
and writes one sentence per predictor in APA style in the following
format:

A robust linear regression was conducted to predict DV from PREDS.

## Usage

``` r
apa_robust(data, outcome, predictors, dv = outcome)
```

## Arguments

- data:

  The data frame.

- outcome:

  Name of the outcome column, as a string.

- predictors:

  Names of the predictor columns, as a character vector.

- dv:

  A readable name for the outcome, used in the sentence. Defaults to
  `outcome`.

## Value

The write-up as text.

## Examples

``` r
apa_robust(mtcars, "mpg", c("wt", "hp"))
#> A robust linear regression was conducted to predict mpg from wt, hp. wt was a significant predictor (b = -3.85, SE = 0.68, t(29) = -5.67, p < .001). hp was a significant predictor (b = -0.03, SE = 0.01, t(29) = -4.46, p < .001).
```
