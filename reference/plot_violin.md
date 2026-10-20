# Violin plot

Draws a violin plot of a numeric variable for each group. The width of
each shape shows how common each value is.

## Usage

``` r
plot_violin(data, var, group)
```

## Arguments

- data:

  A data frame.

- var:

  Name of the numeric column to plot, as a string.

- group:

  Name of the column tha defines the groups, as a string.

## Value

A ggplot object.

## Examples

``` r
plot_violin(iris, "Sepal.Length", "Species")
```
