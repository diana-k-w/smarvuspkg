# APA write-up for an independent samples t-test

Runs an independent-samples (Welch) t-test and writes an APA-formatted
text in the following format:

An independent-samples t-test was conducted to compare DV between LEVEL1
(M = MEAN1, SD = SD1) and LEVEL2 (M = MEAN2, SD = SD2). There was a
significant (or non-significant) difference; t(DF) = TVALUE, p PVALUE.

## Usage

``` r
apa_t_test(x, y, dv = "the DV", level1 = "level 1", level2 = "level 2")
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

## Examples

``` r
apa_t_test(mtcars$mpg[mtcars$am == 0], mtcars$mpg[mtcars$am == 1],
dv = "mpg", level1 = "automatic", level2 = "manual")
#> An independent-samples t-test was conducted to compare mpg between automatic (M = 17.1, SD = 3.8) and manual (M = 24.4, SD = 6.2). There was a significant difference; t(18.3) = -3.77, p = .001.
```
