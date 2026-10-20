# Convert columns to numbers

Turns the chosen columns into numeric columns. Anything that is not a
number (such as "Not Administered") becomes NA.

## Usage

``` r
convert_numeric(data, cols)
```

## Arguments

- data:

  A data frame.

- cols:

  Names of the columns to convert, as a character vector.

## Value

The data frame with the chosen columns converted to numbers.

## Examples

``` r
df <- data.frame(q1 = c("1", "2", "Not Administered"))
convert_numeric(df, "q1")
#>   q1
#> 1  1
#> 2  2
#> 3 NA
```
