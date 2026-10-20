# Bar chart for a Likert item

Draws how many respondents choose each answer on a Likert item,
optionally split by group. Respondents with a missing answer or group
are left out.

## Usage

``` r
plot_likert(data, item, group = NULL, percent = FALSE)
```

## Arguments

- data:

  A data frame.

- item:

  Name of the Likert item column, as a string.

- group:

  Optional name of a column to split the bars by.

- percent:

  If `TRUE`, show percentages instead of counts. Default is `FALSE`.

## Value

A ggplot object.

## Examples

``` r
df <- data.frame(item = c(1, 2, 3, 4, 5, 3, 4, 2),
group = rep(c("A", "B"), 4))
plot_likert(df, "item")

plot_likert(df, "item", group = "group", percent = TRUE)
```
