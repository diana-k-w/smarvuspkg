# APA write-up for a one-way ANOVA

Runs a one-way ANOVA and writes an APA-formatted text in the following
format:

A one-way ANOVA was conducted to compare DV across K groups. There was a
significant (or non-significant) effect of group; F(DF1, DF2) = FVALUE,
p PVALUE.

## Usage

``` r
apa_anova(data, var, group, dv = "the DV")
```

## Arguments

- data:

  The data frame.

- var:

  Name of the numeric column, as a string.

- group:

  Name of the column with the groups, as a string.

- dv:

  Name of the variable to use in the sentence. Defaults to `the DV`.

## Value

The write-up as text.

## Examples

``` r
apa_anova(iris, "Sepal.Length", "Species")
#> A one-way ANOVA was conducted to compare the DV across 3 groups. There was a significant effect of group; F(2, 147) = 119.26, p < .001.
```
