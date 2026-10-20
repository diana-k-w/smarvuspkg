# Clean theme for smarvuspkg plots

A simple, minimal ggplot2 theme used by the plot functions in this
package. You can also add it to your own ggplot2 plots to give them the
same look.

## Usage

``` r
theme_smarvus(base_size = 12)
```

## Arguments

- base_size:

  Base text size for the plot. Default is 12.

## Value

A ggplot2 theme object. to be added to a plot with `+`.

## Examples

``` r
ggplot2::ggplot(mtcars, ggplot2::aes(x = wt, y = mpg)) +
  ggplot2::geom_point() +
  theme_smarvus()
```
