# Set contrast coding for a group variable

Turns a column into a factor and applies the chosen contrast coding, for
use in later regression or ANOVA models.

## Usage

``` r
set_contrasts(data, group, type = "sum")
```

## Arguments

- data:

  A data frame.

- group:

  Name of the group column, as a string.

- type:

  The coding to use: `"sum"` (the default), `"helmert"` or `"treatment"`
  (dummy coding).

## Value

The data frame with the group column converted to a factor with the
chosen contrasts.

## Examples

``` r
df <- set_contrasts(iris, "Species", type = "sum")
contrasts(df$Species)
#>            [,1] [,2]
#> setosa        1    0
#> versicolor    0    1
#> virginica    -1   -1
```
