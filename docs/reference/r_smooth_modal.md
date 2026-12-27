# Smooth a classification

Replaces each cell by the most frequent class in a moving window. With
several windows the filter is applied one after the other, for example
first 5x5 and then 3x3. Ties go to the smallest class.

## Usage

``` r
r_smooth_modal(r, window = c(5, 3), ...)
```

## Arguments

- r:

  classified raster

- window:

  size(s) of the window in cells, odd numbers

- ...:

  passed to
  [`terra::writeRaster()`](https://rspatial.github.io/terra/reference/writeRaster.html)

## Value

Smoothed raster. Cells without data stay `NA`.

## Examples

``` r
m <- matrix(1, 5, 5)
m[3, 3] <- 2
terra::unique(r_smooth_modal(terra::rast(m), window = 3))
#>   lyr.1
#> 1     1
```
