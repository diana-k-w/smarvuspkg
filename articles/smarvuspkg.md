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

## The Codebook

`smarvus_codebook` describes every column of `smarvus`, with one row per
column. It holds the question text, the scale and subscale each question
belongs to, whether it is reverse scored, and a descriptive name for the
question columns.

``` r

dim(smarvus_codebook)
#> [1] 787  12

questions <- smarvus_codebook[!is.na(smarvus_codebook$new_name), ]
head(questions[c("variable_label", "new_name", "sub_scale")])
#>    variable_label                      new_name       sub_scale
#> 31         Q7.1_1      stars_01_test_study_exam            Test
#> 32         Q7.1_2 stars_02_interp_journal_table  Interpretation
#> 33         Q7.1_3     stars_03_help_ask_teacher Asking for Help
#> 34         Q7.1_4      stars_04_test_coursework            Test
#> 35         Q7.1_5 stars_05_interp_data_decision  Interpretation
#> 36         Q7.1_6  stars_06_interp_read_article  Interpretation
```

Looking up a column

``` r

smarvus_codebook[smarvus_codebook$variable_label == "Q7.1_1",
                 c("variable_label", "new_name", "description_question_item")]
#>    variable_label                 new_name
#> 31         Q7.1_1 stars_01_test_study_exam
#>                              description_question_item
#> 31 Studying for an examination in a statistics course.
```

Using descriptive names

``` r

lookup <- setNames(smarvus_codebook$new_name, smarvus_codebook$variable_label)
lookup <- lookup[!is.na(lookup)]

renamed <- rename_columns(smarvus, lookup)
grep("^stars_\\d", names(renamed), value = TRUE)
#>  [1] "stars_01_test_study_exam"         "stars_02_interp_journal_table"   
#>  [3] "stars_03_help_ask_teacher"        "stars_04_test_coursework"        
#>  [5] "stars_05_interp_data_decision"    "stars_06_interp_read_article"    
#>  [7] "stars_07_interp_choose_analysis"  "stars_08_test_take_exam"         
#>  [9] "stars_09_interp_car_advert"       "stars_10_test_enter_test_room"   
#> [11] "stars_11_interp_p_value"          "stars_12_interp_data_entry"      
#> [13] "stars_13_test_different_answer"   "stars_14_interp_null_hypothesis" 
#> [15] "stars_15_test_wake_test_day"      "stars_16_help_ask_teacher_output"
#> [17] "stars_17_interp_lottery_odds"     "stars_18_interp_watch_output"    
#> [19] "stars_19_help_ask_lab_output"     "stars_20_interp_abstract"        
#> [21] "stars_21_test_enrol_course"       "stars_22_test_review_marked_exam"
#> [23] "stars_23_help_ask_student_output"
```

Finding the items of a subscale

``` r

items <- smarvus_codebook$variable_label[
  smarvus_codebook$measurement_scale == "STARS" &
    smarvus_codebook$sub_scale == "Test"
]

scored <- compute_mean(smarvus, items, "stars_test_anxiety")
```
