# Percent of the total

Percent of the total

## Usage

``` r
percent_of_total(x, digits = 2, na.rm = FALSE)
```

## Arguments

- x:

  numeric vector

- digits:

  number of digits to round to

- na.rm:

  ignore `NA`s in the total?

## Value

Numeric vector, `x` as percent of its sum.

## Examples

``` r
percent_of_total(c(1, 1, 2))
#> [1] 25 25 50
```
