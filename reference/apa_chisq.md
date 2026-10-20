# APA write-up for a chi-squared test

With one variable, writes up a goodness-of-fit test with the following
format:

A chi-squared goodness-of-fit test was conducted on VAR1. There was a
significant (or non-significant) difference between the observed and
expected frequencies; chi-squared(DF, N = N) = CHI, p PVALUE.

With two variables, writes up a test of independence with the following
format:

A chi-squared test of independence was conducted to examine the
relationship between VAR1 and VAR2. There was a significant (or
non-significant) association; chi_squared(DF, N = N) = CHI, p PVALUE.

## Usage

``` r
apa_chisq(data, var1, var2 = NULL)
```

## Arguments

- data:

  The data frame.

- var1:

  name of the first categorical column, as a string.

- var2:

  Optional name of a second categorical column, as a string.

## Value

The write-up as text.

## Examples

``` r
df <- data.frame(
  group = c(rep("A", 30), rep("B", 30)),
  answer = c(rep("Yes", 20), rep("No", 10), rep("Yes", 10), rep("No", 20))
)
apa_chisq(df, "answer")
#> A chi-squared goodness-of-fit test was conducted on answer. There was a non-significant difference between the observed and expected frequencies; χ²(1, N = 60) = 0.00, p = 1.000.
apa_chisq(df, "group", "answer")
#> A chi-squared test of independence was conducted to examine the relationship between group and answer. There was a significant association; χ²(1, N = 60) = 5.40, p = .020.
```
