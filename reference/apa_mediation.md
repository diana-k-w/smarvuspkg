# APA write-up for a mediation analysis

Tests whether a mediator explains the effect of a predictor on an
outcome and writes the four paths in APA style (see
[`test_mediation()`](https://diana-k-w.github.io/smarvuspkg/reference/test_mediation.md))
in the following format:

A mediation analysis was conducted to test whether MLABEL mediated the
relationship between XLABEL and YLABEL. The total effect of XLABEL on
YLABEL was significant (or non-significant) (b = BC, p PC). The effect
of XLABEL on MLABEL was significant (or non-significant) (b = BA, p PA),
and the effect of MLABEL on YLABEL, controlling for XLABEL, was
significant (or non-significant) (b = BB, p PB). The direct effect of
XLABEL on YLABEL was significant (or non-significant) (b = BD, p PD).

## Usage

``` r
apa_mediation(data, x, m, y, x_label = x, m_label = m, y_label = y)
```

## Arguments

- data:

  The data frame.

- x:

  Name of the predictor column, as a string.

- m:

  Name of the mediator column, as a string.

- y:

  Name of the outcome column, as a string.

- x_label:

  A readable name for the predictor, used in the sentence.

- m_label:

  A readable name for the mediator, used in the sentence.

- y_label:

  A readable name for the outcome, used in the sentence.

## Value

The write-up as text.

## Examples

``` r
apa_mediation(mtcars, "wt", "hp", "mpg")
#> A mediation analysis was conducted to test whether hp mediated the relationship between wt and mpg. The total effect of wt on mpg was significant (b = -5.34, p < .001). The effect of wt on hp was significant (b = 46.16, p < .001), and the effect of hp on mpg, controlling for wt, was significant (b = -0.03, p = .001). The direct effect of wt on mpg was significant (b = -3.88, p < .001).
```
