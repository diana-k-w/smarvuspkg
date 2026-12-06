# Rename columns

Renames the columns named in a lookup and leaves all other columns as
they are.

## Usage

``` r
rename_columns(data, lookup)
```

## Arguments

- data:

  A data frame.

- lookup:

  A named character vector. Each name is an existing column name, and
  each value is the new name for it.

## Value

The data frame with the chosen columns renamed. A warning is given for
any name in the lookup that is not a column of the data.

## Examples

``` r
df <- data.frame(q1 = 1:2, q2 = 3:4, q3 = 5:6)
rename_columns(df, c(q1 = "anxiety_1", q2 = "anxiety_3"))
#>   anxiety_1 anxiety_3 q3
#> 1         1         3  5
#> 2         2         4  6
```
