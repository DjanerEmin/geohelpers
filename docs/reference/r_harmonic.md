# Harmonic regression for a raster time series

`r_harmonic()` fits a cycle to each cell, `r_harmonic_predict()` gives
the expected values for any date. Subtract them from the images to see
where the vegetation is different from its normal seasonal course. To
judge a new year, fit the model to the years before only.

## Usage

``` r
r_harmonic(r, dates, period = 365.25, ...)

r_harmonic_predict(fit, dates, period = 365.25, ...)
```

## Arguments

- r:

  raster with one layer per date

- dates:

  dates (or numeric time steps), one per layer of `r`, or the dates to
  predict

- period:

  length of a cycle in units of `time`: `365.25` for dates, `12` for
  months

- ...:

  passed to
  [`terra::writeRaster()`](https://rspatial.github.io/terra/reference/writeRaster.html)

- fit:

  result of `r_harmonic()`

## Value

`r_harmonic()` returns a raster with the layers `mean`, `amplitude` and
`phase`, `r_harmonic_predict()` one layer per date.

## Examples

``` r
month <- 1:12
ndvi <- 0.6 + 0.2 * cos(2 * pi * month / 12 - pi)
r <- terra::rast(nrows = 1, ncols = 2, nlyrs = 12, vals = rep(ndvi, each = 2))

fit <- r_harmonic(r, month, period = 12)
expected <- r_harmonic_predict(fit, month, period = 12)
r - expected
#> class       : SpatRaster
#> size        : 1, 2, 12  (nrow, ncol, nlyr)
#> resolution  : 180, 180  (x, y)
#> extent      : -180, 180, -90, 90  (xmin, xmax, ymin, ymax)
#> coord. ref. : lon/lat WGS 84 (CRS84) (OGC:CRS84)
#> source(s)   : memory
#> names       : lyr.1, lyr.2, lyr.3, lyr.4, lyr.5, lyr.6, ...
#> min values  :    -0,    -0,    -0,    -0,     0,     0, ...
#> max values  :    -0,    -0,    -0,    -0,     0,     0, ...
```
