# Check a linear regression model

Draws diagnostic plots (diagnostic plots) for a linear regression model.

## Usage

``` r
check_lm(data, outcome, predictors)
```

## Arguments

- data:

  A data frame.

- outcome:

  Name of the outcome column, as a string.

- predictors:

  Names of the predictor columns, as a character vector.

## Value

No value is returned. The plots are drawn.

## Examples

``` r
check_lm(mtcars, "mpg", c("wt", "hp"))
```
