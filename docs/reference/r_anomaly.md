# Deviation from a reference area

`r_anomaly()` subtracts the mean of a reference area (for example a
forest stand) from each layer, which removes the season. `r_extreme()`
marks the cells in the lowest or highest part of each layer. The sum
over all layers then shows where this happens again and again.

## Usage

``` r
r_anomaly(r, aoi = NULL, relative = FALSE, ...)

r_extreme(r, prob = 0.05, lower = TRUE, ...)
```

## Arguments

- r:

  raster with one layer per date

- aoi:

  sf object with the reference area. `NULL` uses the whole raster.

- relative:

  divide by the mean?

- ...:

  passed to
  [`terra::writeRaster()`](https://rspatial.github.io/terra/reference/writeRaster.html)

- prob:

  share of the cells to mark in each layer

- lower:

  mark the lowest values? Otherwise the highest.

## Value

`r_anomaly()` returns the deviations, `r_extreme()` a raster with `1`
for the marked cells and `0` for the others.

## Examples

``` r
r <- terra::rast(nrows = 1, ncols = 5, nlyrs = 2,
                 vals = c(1, 5, 5, 6, 8, 2, 9, 9, 9, 11))
terra::values(r_anomaly(r))
#>      lyr.1 lyr.2
#> [1,]    -4    -6
#> [2,]     0     1
#> [3,]     0     1
#> [4,]     1     1
#> [5,]     3     3
terra::values(sum(r_extreme(r, prob = 0.2)))
#>      sum
#> [1,]   2
#> [2,]   0
#> [3,]   0
#> [4,]   0
#> [5,]   0
```
