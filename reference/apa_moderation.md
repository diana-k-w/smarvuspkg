# APA write-up for a moderation analysis

Tests whether a moderator changes the effect of a predictor on an
outcome and writes the result in APA style in the following format:

A moderation analysis was conducted to test whether MODERATOR moderated
the effect of PREDICTOR on DV. The interaction was significant (or
non-significant); b = B, t(DF) = TVALUE, p PVALUE.

## Usage

``` r
apa_moderation(data, outcome, predictor, moderator, dv = outcome)
```

## Arguments

- data:

  The data frame.

- outcome:

  Name of the outcome column, as a string.

- predictor:

  Name of the predictor column, as a string.

- moderator:

  Name of the moderator column, as a string.

- dv:

  A readable name for the outcome, used in the sentence. Defaults to
  `outcome`.

## Value

The write-up as text.

## Examples

``` r
apa_moderation(mtcars, "mpg", "wt", "hp")
#> A moderation analysis was conducted to test whether hp moderated the effect of wt on mpg. The interaction was significant; b = 0.03, t(28) = 3.75, p < .001.
```
