# Rows around the maximum

Keeps the row with the largest value of a column and its `n` neighbours
on each side, for example to look for the top of an edge close to the
strongest curvature.

## Usage

``` r
slice_around_max(data, column, n = 0)
```

## Arguments

- data:

  a data frame or matrix

- column:

  name or number of the column

- n:

  number of rows to keep before and after the maximum

## Value

The same type as `data`. No rows if the column has only `NA`s.

## Examples

``` r
slice_around_max(data.frame(id = 1:5, z = c(1, 2, 9, 3, 1)), "z", n = 1)
#>   id z
#> 2  2 2
#> 3  3 9
#> 4  4 3
```
