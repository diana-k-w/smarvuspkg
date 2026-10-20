# Boxplot

Draws a boxplot of a numeric variable for each group.

## Usage

``` r
plot_boxplot(data, var, group)
```

## Arguments

- data:

  A data frame.

- var:

  Name of the numeric column to plot, as a string.

- group:

  Name of the column that defines the groups, as a string.

## Value

A ggplot object.

## Examples

``` r
plot_boxplot(iris, "Sepal.Length", "Species")
```
