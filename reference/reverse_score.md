# Reverse-score survey items

Reverses the scoring of chosen items (for example, 1 become 5 on a 1-5
scale). The reversed scores are added as new column ending in `_r` and
the original columns are left unchanged.

## Usage

``` r
reverse_score(data, items, min = 1, max = 5)
```

## Arguments

- data:

  A data frame.

- items:

  Names of the columns to reverse, as a character vector.

- min:

  The lowest possible answer on the scale. Default is 1.

- max:

  The highest possible answer on the scale. Default is 5.

## Value

The data frame with one new `_r` column per item.

## Examples

``` r
df <- data.frame(q1 = c(1, 2, 5))
reverse_score(df, "q1", min = 1, max = 5)
#>   q1 q1_r
#> 1  1    5
#> 2  2    4
#> 3  5    1
```
