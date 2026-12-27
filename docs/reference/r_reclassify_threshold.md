# Reclassify by thresholds

Cuts the values at one or more thresholds, without having to write the
reclassification matrix. `r_reclassify_quantile()` takes the thresholds
from the quantiles, so that the classes are of about equal size.

## Usage

``` r
r_reclassify_threshold(r, threshold, becomes, right = TRUE, ...)

r_reclassify_quantile(r, n = 10, ...)
```

## Arguments

- r:

  raster

- threshold:

  thresholds in increasing order

- becomes:

  the new values, one more than there are thresholds

- right:

  if `TRUE` a value equal to a threshold belongs to the class below it,
  otherwise to the class above it

- ...:

  passed to
  [`terra::writeRaster()`](https://rspatial.github.io/terra/reference/writeRaster.html)

- n:

  number of classes

## Value

Reclassified raster.

## Examples

``` r
r <- terra::rast(nrows = 1, ncols = 4, vals = c(1, 5, 6, 20))
terra::values(r_reclassify_threshold(r, c(5, 10), becomes = 1:3))
#>      lyr.1
#> [1,]     1
#> [2,]     1
#> [3,]     2
#> [4,]     3
terra::values(r_reclassify_quantile(r, n = 2))
#>      lyr.1
#> [1,]     1
#> [2,]     1
#> [3,]     2
#> [4,]     2
```
