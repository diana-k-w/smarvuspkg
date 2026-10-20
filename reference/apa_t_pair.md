# APA write-up for a Paired-Samples T-Test

@description Runs a paired-samples t-test and writes an APA-formatted
text in the following format:

## Usage

``` r
apa_t_pair(x, y, dv = "the DV", level1 = "level 1", level2 = "level 2")
```

## Arguments

- x:

  A vector of the values for level 1.

- y:

  A vector of the values for level 2.

- dv:

  Name of the variable describing the DV in the output statement.

- level1:

  Label describing level 1 in the output statement.

- level2:

  Label describing level 2 in the output statement.

## Value

The write-up as text.

## Details

A paired-samples t-test was conducted to compare DV between LEVEL1 (M =
MEAN1, SD = SD1) and LEVEL2 (M = MEAN2, SD = SD2). There was a
significant (or non-significant) difference; t(DF) = TVALUE, p PVALUE.

## Examples

``` r
df <- data.frame(before =c(5, 6, 7, 8, 9), after = c(6, 7, 9, 8, 11))
apa_t_pair(df$before, df$after, dv = "score",
level1 = "before", level2 = "after")
#> A paired-samples t-test was conducted to compare score between before (M = 7.0, SD = 1.6) and after (M = 8.2, SD = 1.9). There was a significant difference; t(4) = -3.21, p = .033.
```
