# APA write-up for a two-way factorial ANOVA

Runs a two-way factorial ANOVA (Type III sums of squares) and writes the
two main effects and the interaction as a paragraph in APA style in the
following format:

A two-way factorial ANOVA was conducted to examine the effects of
FACTOR1 and FACTOR2 on DV. There was a significant (or non-significant)
main effect of FACTOR1; F(DF1, DFERR) = F1, p P1. There was a
significant (or non-significant) main effect of FACTOR2; F(DF2, DFERR) =
F2, p P2. The interaction between FACTOR1 and FACTOR2 was significant
(or non-significant); F(DF3, DFERR) = F3, p P3.

## Usage

``` r
apa_factorial(data, var, factor1, factor2, dv = var)
```

## Arguments

- data:

  A data frame.

- var:

  Name of the numeric column, as a string.

- factor1:

  Name of the first factor column, as a string.

- factor2:

  Name of the second factor column, as a string.

- dv:

  Name of the variable to use in the sentence. Defaults to `var`.

## Value

The write-up as text.

## Examples

``` r
apa_factorial(mtcars, "mpg", "cyl", "am")
#> A two-way factorial ANOVA was conducted to examine the effects of cyl and am on mpg. There was a significant main effect of cyl; F(2, 26) = 22.32, p < .001. There was a non-significant main effect of am; F(1, 26) = 3.25, p = .083. The interaction between cyl and am was non-significant; F(2, 26) = 1.38, p = .269.
```
