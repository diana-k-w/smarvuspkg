# APA write-up for a linear regression

Fits a linear regression and writes the results in APA style in the
following format:

A linear regression was conducted to predict DV from PREDS. The model
was significant (or non-significant); F(DF1, DF2) = FVALUE, p PVALUE,
R-squared = R2.

## Usage

``` r
apa_lm(data, outcome, predictors, dv = "the outcome")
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
apa_lm(mtcars, "mpg", c("wt", "hp"))
#> A linear regression was conducted to predict the outcome from wt, hp. The model was significant; F(2, 29) = 69.21, p < .001, R-squared = 0.83.
apa_lm(mtcars, "mpg", c("wt", "hp"), dv = "fuel economy")
#> A linear regression was conducted to predict fuel economy from wt, hp. The model was significant; F(2, 29) = 69.21, p < .001, R-squared = 0.83.
```
