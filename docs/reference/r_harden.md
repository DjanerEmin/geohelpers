# Turn a continuous raster into a mask

Turn a continuous raster into a mask

## Usage

``` r
r_harden(r, threshold, above = FALSE, value = 1, other = NA, right = TRUE, ...)
```

## Arguments

- r:

  raster, for example a forest cover in percent

- threshold:

  threshold value

- above:

  keep the values above the threshold? By default those below (and equal
  to) it are kept.

- value:

  value for the kept cells

- other:

  value for all other cells

- right:

  if `TRUE` a value equal to a threshold belongs to the class below it,
  otherwise to the class above it

- ...:

  passed to
  [`terra::writeRaster()`](https://rspatial.github.io/terra/reference/writeRaster.html)

## Value

Raster with `value` and `other`. Cells without data stay `NA`.

## Examples

``` r
r <- terra::rast(nrows = 1, ncols = 4, vals = c(10, 45, 60, NA))
terra::values(r_harden(r, 45, above = TRUE))
#>      lyr.1
#> [1,]    NA
#> [2,]    NA
#> [3,]     1
#> [4,]   NaN
terra::values(r_harden(r, 45, above = TRUE, other = 0))
#>      lyr.1
#> [1,]     0
#> [2,]     0
#> [3,]     1
#> [4,]   NaN
```
