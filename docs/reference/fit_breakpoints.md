# Breakpoints in a time series

Fits a piecewise linear model with `n` breakpoints, using the package
'segmented'. `r_breakpoints()` does this for each cell of a raster time
series.

## Usage

``` r
fit_breakpoints(value, date, n = 2, weights = NULL)

r_breakpoints(r, dates, n = 2, weights = NULL, ...)
```

## Arguments

- value:

  numeric vector with the observations

- date:

  dates of the observations, as `Date` or numeric

- n:

  number of breakpoints

- weights:

  optional weights, for example from
  [`fuzzy_membership()`](fuzzy_membership.md) on the month to give
  summer images more importance

- r:

  raster with one layer per date

- dates:

  vector of dates, one per layer, see [`path_date()`](path_date.md)

- ...:

  passed to
  [`terra::writeRaster()`](https://rspatial.github.io/terra/reference/writeRaster.html)

## Value

`fit_breakpoints()` returns a tibble with `n` rows and the columns
`date` and `value` (the fitted value at the breakpoint).

`r_breakpoints()` returns a raster with the layers `date_1`, ...,
`value_1`, .... The dates are days since 1970-01-01, turn them into
dates with `as.Date(x, origin = "1970-01-01")`.

Both give `NA` if no breakpoints can be found.

## Details

The search for the breakpoints starts from random values. Call
[`set.seed()`](https://rdrr.io/r/base/Random.html) first to get the same
result again. `r_breakpoints()` is slow, try it on a small crop first.

## Examples

``` r
set.seed(1)
date <- as.Date("2020-01-01") + seq(0, 200, by = 10)
value <- c(rep(10, 10), 10 - 0:10) + rnorm(21, sd = 0.05)
fit_breakpoints(value, date, n = 1)
#> # A tibble: 1 × 2
#>   date       value
#>   <date>     <dbl>
#> 1 2020-04-09  10.0
```
