# Most frequent value

Most frequent value

## Usage

``` r
majority(x)
```

## Arguments

- x:

  a vector, `NA`s are ignored

## Value

The most frequent value, of the same type as `x`. With ties the smallest
value is returned.

## Examples

``` r
majority(c(1, 2, 2))
#> [1] 2
majority(c("forest", "water", "forest"))
#> [1] "forest"
```
