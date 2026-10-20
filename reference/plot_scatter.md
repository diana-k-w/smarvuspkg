# Scatterplot

Draws a scatterplot of tw numeric variables, with an optional straight
line showing the overall trend.

## Usage

``` r
plot_scatter(data, x, y, line = TRUE)
```

## Arguments

- data:

  A data frame.

- x:

  Name of the column for the horizontal axis, as a string.

- y:

  Name of the column for the vertical axis, as a string.

- line:

  If `TRUE`, add a straight line of best fit. Default is `TRUE`.

## Value

A ggplot object that can be customized with ggplot2 layers.

## Examples

``` r
plot_scatter(iris, "Sepal.Length", "Petal.Length")

plot_scatter(iris, "Sepal.Length", "Petal.Length", line = FALSE)
```
