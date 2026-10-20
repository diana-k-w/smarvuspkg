# Keep only valid respondents

Removes respondents who did not finish the survey, were marked
ineligible, or failed the attention checks. A message reports how many
respondents were kept.

## Usage

``` r
filter_valid(
  data,
  complete = TRUE,
  eligibility = TRUE,
  attention = TRUE,
  crt = FALSE,
  eligibility_cols = c("eligibility_ug", "eligibility_stats")
)
```

## Arguments

- data:

  A data frame.

- complete:

  If `TRUE`, keep only respondents with progress of 100.

- eligibility:

  If `TRUE`, remove respondents answering "No" in the eligibility
  columns. Blanks are kept.

- attention:

  If `TRUE`, remove respondents who failed the attention checks (see
  [`check_attention()`](https://diana-k-w.github.io/smarvuspkg/reference/check_attention.md)).

- crt:

  If `TRUE`, also remove respondents who said they looked up the answers
  online (`crt_check2`). Default is `FALSE`.

- eligibility_cols:

  Names of the eligibility columns.

## Value

The data frame with only the valid respondents.

## Examples

``` r
df <- data.frame(
progress = c(100, 50, 100),
eligibility_ug = c("Yes", "Yes", "No"),
eligibility_stats = c("Yes", "Yes", "Yes")
)
filter_valid(df, attention = FALSE)
#> Kept 1 of 3 respondents.
#>   progress eligibility_ug eligibility_stats
#> 1      100            Yes               Yes
```
