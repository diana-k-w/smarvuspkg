# Plot group means

Draws the mean of a variable for each group, with error bars showing the
mean plus or minus 1.96 standard errors (an approximate 95% interval).

## Usage

``` r
plot_means(data, var, group)
```

## Arguments

- data:

  A data frame.

- var:

  Name of the numeric column, as a string.

- group:

  Name of the column that defines the groups, as a string.

## Value

A ggplot object.

## Examples

``` r
plot_means(iris, "Sepal.Length", "Species")
```
