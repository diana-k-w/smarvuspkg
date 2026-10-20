# APA-style theme for plots

A plain black and white ggplot2 theme that follows APA figure
guidelines: no gridlines, black axis lines, and a sans-serif font.
Titles are left out because APA puts the figure number and title above
the figure, in the caption of your document. Add it to your own ggplot2
plots with `+`.

## Usage

``` r
theme_apa(base_size = 12)
```

## Arguments

- base_size:

  Base text size for the plot. Default is 12.

## Value

A ggplot2 theme object

## Examples

``` r
ggplot2::ggplot(mtcars, ggplot2::aes(x = wt, y = mpg)) +
  ggplot2::geom_point() +
  theme_apa()
```
