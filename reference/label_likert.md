# Add labels to Likert items

Adds a labelled version of each chosen item (for example, 1 becomes
"Strongly disagree"). The labelled versions are new columns ending in
`_label`, and the original columns are left unchanged.

## Usage

``` r
label_likert(data, items, labels)
```

## Arguments

- data:

  A data frame.

- items:

  Names of the items to label, as a character vector.

- labels:

  The label wording in order, from the lowest answer (1) up.

## Value

The data frame with one new `_label` column per item.

## Examples

``` r
df <- data.frame(q1 = c(1, 3, 5))
agree <- c("Strongly disagree", "Disagree", "Neutral", "Agree", "Strongly agree")
label_likert(df, "q1", labels = agree)
#>   q1          q1_label
#> 1  1 Strongly disagree
#> 2  3           Neutral
#> 3  5    Strongly agree
```
