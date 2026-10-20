# Check attention-check items

Checks whether each respondent gave the expected answer on the survey's
attention-check items. Blank answers are not counted as failures.

## Usage

``` r
check_attention(
  data,
  checks = c(Q7.1_24 = 1, Q8.1_21 = 5, Q9.1_22 = 1, Q11.1_9 = 3, Q13.1_17 = 2, Q15.1_9 =
    4)
)
```

## Arguments

- data:

  A data frame.

- checks:

  A named numeric vector. The names are the attention-check columns and
  the values are the correct answers. The default is the six
  attebtion-check items in the SMARVUS survey.

## Value

A logistical vector with one value per respondent: `TRUE` if they passed
every check, `FALSE` otherwise.

## Examples

``` r
df <- data.frame(q1 = c(1, 2, 1), q2 = c(5, 5, 4))
check_attention(df, checks = c(q1 = 1, q2 = 5))
#> [1]  TRUE FALSE FALSE
```
