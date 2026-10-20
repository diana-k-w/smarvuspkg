# Histogram

Draws and histogram showing how to values of a numeric variable are
spread out.

## Usage

``` r
plot_histogram(data, var, bins = 30)
```

## Arguments

- data:

  A data frame.

- var:

  Name of the numeric column to plot, as a string.

- bins:

  Number of bars. Default is 30.

## Value

A ggplot object.

## Examples

``` r
plot_histogram(iris, "Sepal.Length", bins = 15)
#> `stat_bin()` using `bins = 30`. Pick better value `binwidth`.
```
