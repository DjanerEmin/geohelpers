# Raster values along profiles

Samples a raster at regular distances along lines. The rows are in the
direction of the line.

## Usage

``` r
profile_extract(r, profiles, step = NULL, method = c("simple", "bilinear"))
```

## Arguments

- r:

  raster, for example elevation and curvature

- profiles:

  sf object with lines, as from
  [`st_perpendicular()`](st_perpendicular.md)

- step:

  distance between the samples in map units. By default the cell size.

- method:

  `"simple"` for the value of the cell, `"bilinear"` to interpolate

## Value

Tibble with `profile` (row of `profiles`), the attributes of `profiles`,
`distance` from the start, `x`, `y` and the raster values.

## See also

[`profile_break()`](profile_break.md),
[`profile_slope()`](profile_slope.md)

## Examples

``` r
dem <- terra::rast(nrows = 5, ncols = 10, xmin = 0, xmax = 10, ymin = 0,
                   ymax = 5, crs = "EPSG:32632", vals = rep(1:10, 5),
                   names = "z")
line <- sf::st_sfc(sf::st_linestring(rbind(c(0.5, 2.5), c(5.5, 2.5))), crs = 32632)
profile_extract(dem, line)
#> # A tibble: 6 × 5
#>   profile distance     x     y     z
#>     <int>    <dbl> <dbl> <dbl> <int>
#> 1       1        0   0.5   2.5     1
#> 2       1        1   1.5   2.5     2
#> 3       1        2   2.5   2.5     3
#> 4       1        3   3.5   2.5     4
#> 5       1        4   4.5   2.5     5
#> 6       1        5   5.5   2.5     6
```
