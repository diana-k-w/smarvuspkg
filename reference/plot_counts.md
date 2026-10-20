# Bar chart of counts

Draws how many respondents gave each answer to a categorical variable.

## Usage

``` r
plot_counts(data, var, top = NULL)
```

## Arguments

- data:

  A data frame.

- var:

  Name of the column to count, as a string.

- top:

  Optional. If given, show only the most common`top` answers.

## Value

A ggplot object.

## Examples

``` r
plot_counts(iris, "Species")
```
