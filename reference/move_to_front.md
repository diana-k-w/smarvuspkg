# Move columns to the front of the data

Puts the chosen columns first, in the order you give them, and keeps all
other columns in their original order.

## Usage

``` r
move_to_front(data, cols)
```

## Arguments

- data:

  A data frame.

- cols:

  Names of the columns to move, as a character vector.

## Value

The data frame with the chosen columns first.

## Examples

``` r
df <- data.frame(q1 = 1:2, q2 = 3:4, score = 5:6)
move_to_front(df, "score")
#>   score q1 q2
#> 1     5  1  3
#> 2     6  2  4
```
