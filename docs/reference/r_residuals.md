# Residuals of a linear model between two rasters

Fits `y ~ x` over all cells and returns the residuals as a raster.

## Usage

``` r
r_residuals(x, y = NULL, ...)
```

## Arguments

- x:

  raster with the predictor. If `y` is missing, a raster (or a list of
  rasters) with two layers, first the predictor and then the response.

- y:

  raster with the response

- ...:

  passed to
  [`terra::writeRaster()`](https://rspatial.github.io/terra/reference/writeRaster.html)

## Value

Raster with the residuals. Cells with `NA` in `x` or `y` are `NA`.

## Examples

``` r
x <- terra::rast(nrows = 1, ncols = 4, vals = c(1, 2, 3, 4))
y <- terra::rast(nrows = 1, ncols = 4, vals = c(2, 4, 6, 9))
terra::values(r_residuals(x, y))
#>      residuals
#> [1,]       0.2
#> [2,]      -0.1
#> [3,]      -0.4
#> [4,]       0.3
```
