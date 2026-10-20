# Frequency table

Counts how many respondents gave each answer to a variable, and what
percentage of the answers that is.

## Usage

``` r
freq_table(data, var)
```

## Arguments

- data:

  A data frame.

- var:

  Name of the column to count, as a string.

## Value

A data frame with one row per answer" `level`, `n`, and `percent`.

## Examples

``` r
df <- data.frame(answer = c("Yes", "No", "Yes", "Yes"))
freq_table(df, "answer")
#>   level n percent
#> 1    No 1      25
#> 2   Yes 3      75
```
