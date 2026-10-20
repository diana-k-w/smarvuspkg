# Format a p-value in APA style

Turns a p-value into APA-style text: values below .001 become "\< .001",
and all others are shown to three decimals without a leading zero (e.g.
"= .043").

## Usage

``` r
format_p(p)
```

## Arguments

- p:

  A p-value (a number, or a vector of numbers).

## Value

A character string, such as `"< .001"` or `"= .043"`.
