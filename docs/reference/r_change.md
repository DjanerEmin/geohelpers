# Change between two rasters

Change between two rasters

## Usage

``` r
r_change(t1, t2, method = c("difference", "relative", "residuals"), ...)
```

## Arguments

- t1, t2:

  rasters of the first and the second date

- method:

  - `"difference"`: `t2 - t1`

  - `"relative"`: `(t2 - t1) / t1`

  - `"residuals"`: residuals of a linear model `t2 ~ t1`, see
    [`r_residuals()`](r_residuals.md). This removes changes which affect
    the whole image, such as another season.

- ...:

  passed to
  [`terra::writeRaster()`](https://rspatial.github.io/terra/reference/writeRaster.html)

## Value

Raster, positive where the value has increased (or is higher than
expected).

## Examples

``` r
t1 <- terra::rast(nrows = 1, ncols = 3, vals = c(1, 2, 4))
t2 <- terra::rast(nrows = 1, ncols = 3, vals = c(2, 2, 2))
terra::values(r_change(t1, t2))
#>      lyr.1
#> [1,]     1
#> [2,]     0
#> [3,]    -2
terra::values(r_change(t1, t2, "relative"))
#>      lyr.1
#> [1,]   1.0
#> [2,]   0.0
#> [3,]  -0.5
```
