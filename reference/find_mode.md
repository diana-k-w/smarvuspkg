# Find the mode

Finds the most common value in a vector. If several values tie, all of
them are returned. Missing values are ignored.

## Usage

``` r
find_mode(x)
```

## Arguments

- x:

  A vector.

## Value

The most frequent value(s) in `x`.

## Examples

``` r
find_mode(c(1, 2, 2, 3))
#> [1] 2
find_mode(c(1, 1, 2, 2))
#> [1] 1 2
```
