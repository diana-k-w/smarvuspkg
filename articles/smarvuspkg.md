# Smarvuspkg Overview

    #> 
    #> Attaching package: 'dplyr'
    #> The following objects are masked from 'package:stats':
    #> 
    #>     filter, lag
    #> The following objects are masked from 'package:base':
    #> 
    #>     intersect, setdiff, setequal, union

## Data

### SMARVUS

Survey of statistics students covering anxiety, self-efficacy,
persistence, the Cognitive Reflection Test, demographics, and
mathematics and statistics education from Terry et al. (2023). Data are
from 12,570 participants. Original data are from
<https://osf.io/mhg94/>.

### Missing values

The data has two kinds of missing answer:

- **`NA`** (blank): the respondent was asked the question but didn’t
  answer it.
- **“Not Administered”**: the respondent was never shown the question.

These mean different things, so check which one you have before deciding
how to handle them.

### Example Use

Data Cleaning

``` r

clean_smarvus <- smarvus |>
filter_valid() |>
  reverse_score(c("Q16.1_2", "Q16.1_3", "Q16.1_4", "Q16.1_5", "Q16.1_7"), min = 1, max = 5)
#> Kept 8224 of 12570 respondents.
```

Statistical Test & APA Formatter

``` r

test_results <- smarvus |>
  test_anova("Q7.1_1", "degree_year")

apa_anova(smarvus, "Q7.1_1", "degree_year", dv = "item Q7.1_1")
#> A one-way ANOVA was conducted to compare item Q7.1_1 across 7 groups. There was a significant effect of group; F(6, 10253) = 5.08, p < .001.
```

Plots & APA Formatter

``` r

smarvus |>
  plot_likert("Q7.1_1", group = "degree_major", percent = TRUE) +
  ggplot2::scale_fill_grey() +
  theme_apa()
```

![](smarvuspkg_files/figure-html/unnamed-chunk-4-1.png)
