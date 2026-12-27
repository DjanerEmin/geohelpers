# Dark object subtraction

Subtracts the darkest value of each layer, a simple correction for
atmospheric haze.

## Usage

``` r
r_dark_subtract(r, dark = NULL, ...)
```

## Arguments

- r:

  raster with one layer per band

- dark:

  values to subtract, one per layer. By default the minimum of each
  layer of `r`. If `r` is a small crop, calculate the minimum on the
  full scene and give it here.

- ...:

  passed to
  [`terra::writeRaster()`](https://rspatial.github.io/terra/reference/writeRaster.html)

## Value

Raster with the same layers as `r`.

## Examples

``` r
r <- terra::rast(nrows = 2, ncols = 2, nlyrs = 2, vals = c(5:8, 11:14))
terra::values(r_dark_subtract(r))
#>      lyr.1 lyr.2
#> [1,]     0     0
#> [2,]     1     1
#> [3,]     2     2
#> [4,]     3     3
```
