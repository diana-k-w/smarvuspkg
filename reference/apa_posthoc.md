# APA write-up for post hoc comparisons

Compares every pair of groups after an ANOVA and writes the results in
APA style in the following format:

Post hoc comparisons (LABEL) were conducted on DV.

## Usage

``` r
apa_posthoc(data, var, group, method = "tukey", dv = var)
```

## Arguments

- data:

  The data frame.

- var:

  Name of the numeric column, as a string.

- group:

  Name of the column with the groups, as a string.

- method:

  `"tukey"` (the default), or an adjustment method such as
  `"bonferroni"`, or `"holm"`.

- dv:

  Name of the variable to use in the sentence, Defaults to `var`.

## Value

The write-up as text.

## Examples

``` r
apa_posthoc(iris, "Sepal.Length", "Species")
#> Post hoc comparisons (Tukey HSD) were conducted on Sepal.Length. The versicolor-setosa comparison was significant (p < .001). The virginica-setosa comparison was significant (p < .001). The virginica-versicolor comparison was significant (p < .001).
```
