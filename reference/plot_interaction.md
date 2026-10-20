# Interaction plot

Draws the mean of a variable for each combination of two factors, with
one line per level of the second factor. Lines that are not parallel
suggest an interaction. Missing values are left out.

## Usage

``` r
plot_interaction(data, var, factor1, factor2)
```

## Arguments

- data:

  A data frame.

- var:

  Name of the numeric column, as a string.

- factor1:

  Name of the column shown along the horizontal axis.

- factor2:

  Name of the column shown as separate lines.

## Value

A ggplot object.

## Examples

``` r
df <- data.frame(score = c(3, 4, 5, 2, 3, 4, 5, 4),
group = rep(c("A", "B"), 4),
time = rep(c("Pre", "Post"), each = 4))
plot_interaction(df, "score", "time", "group")
```
