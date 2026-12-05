# Summary of columns

Includes the type, amount of data missing, amount of different values,
amount of empty text, and amount of `Not Administered` questions.

## Usage

``` r
column_summary(data)
```

## Arguments

- data:

  A data frame.

## Value

A data frame with one row per column.

## Examples

``` r
df <- data.frame(
age = c("18-25", "26-30", NA, "18-25"),
score = c(4, NA, 2, 5),
q1 = c("5", "3", "Not Administered", "5"),
note = c("a", "", "b", "a")
)
column_summary(df)
#>   column      type n_missing n_unique n_blank n_not_administered
#> 1    age character         1        2       0                  0
#> 2  score   numeric         1        3       0                  0
#> 3     q1 character         0        3       0                  1
#> 4   note character         0        3       1                  0
```
