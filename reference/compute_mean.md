# Calculates the mean of the chosen questions, for each participant

Calculates the mean of the chosen questions, for each participant

## Usage

``` r
compute_mean(data, items, name)
```

## Arguments

- data:

  A data frame.

- items:

  character vector of column names.

- name:

  the new column, as a string.

## Value

The data with the new column added at the end.

## Details

Missing answers are ignored, so a participant's score is the mean of the
questions they answered. A participant who answered none of them gets
`NaN`. The item columns are converted to numbers in the returned data.

## Examples

``` r
df <- data.frame(q1 = c(5, 1), q2 = c(4, 2), q3 = c(5, 3))

# A subscale: the mean of three questions
df <- compute_mean(df, c("q1", "q2", "q3"), "trait_anxiety")
df
#>   q1 q2 q3 trait_anxiety
#> 1  5  4  5      4.666667
#> 2  1  2  3      2.000000
```
