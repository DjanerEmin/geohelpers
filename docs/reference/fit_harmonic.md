# Harmonic regression

Fits a yearly (or other) cycle to a time series,
`mean + amplitude * cos(2 * pi * time / period - phase)`, for example to
tell an unusual NDVI from the normal seasonal course.

## Usage

``` r
fit_harmonic(value, time, period = 365.25)

predict_harmonic(fit, time)
```

## Arguments

- value:

  numeric vector with the observations, `NA`s are ignored

- time:

  time of the observations, as `Date` or numeric (for example the number
  of the month)

- period:

  length of a cycle in units of `time`: `365.25` for dates, `12` for
  months

- fit:

  result of `fit_harmonic()`

## Value

`fit_harmonic()` returns a list with `mean`, `amplitude`, `phase` (in
radians, 0 to 2 pi), `period` and `fitted`. The first three are `NA` if
there are too few observations. `predict_harmonic()` returns a numeric
vector.

## See also

[`r_harmonic()`](r_harmonic.md) for rasters

## Examples

``` r
month <- 1:24
ndvi <- 0.6 + 0.2 * cos(2 * pi * month / 12 - pi)
fit <- fit_harmonic(ndvi, month, period = 12)
fit$amplitude
#> [1] 0.2
predict_harmonic(fit, time = 25:27)
#> [1] 0.4267949 0.5000000 0.6000000
```
