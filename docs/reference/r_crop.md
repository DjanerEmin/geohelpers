# Crop to an area of interest

Like
[`terra::crop()`](https://rspatial.github.io/terra/reference/crop.html),
but transforms the area to the CRS of the raster first and can add a
buffer.

## Usage

``` r
r_crop(r, aoi, buffer = 0, mask = FALSE, ...)
```

## Arguments

- r:

  raster

- aoi:

  sf object, or the path to a vector file

- buffer:

  distance to add around `aoi`, in map units of the raster (metres if
  the raster is in longitude/latitude)

- mask:

  set the cells outside of the area to `NA`? A cell is inside if its
  centre is.

- ...:

  passed to
  [`terra::writeRaster()`](https://rspatial.github.io/terra/reference/writeRaster.html)

## Value

Cropped raster.

## Examples

``` r
r <- terra::rast(nrows = 10, ncols = 10, xmin = 0, xmax = 100, ymin = 0,
                 ymax = 100, crs = "EPSG:32632", vals = 1:100)
aoi <- st_square(sf::st_sfc(sf::st_point(c(50, 50)), crs = 32632), 20)
r_crop(r, aoi)
#> class       : SpatRaster
#> size        : 4, 4, 1  (nrow, ncol, nlyr)
#> resolution  : 10, 10  (x, y)
#> extent      : 30, 70, 30, 70  (xmin, xmax, ymin, ymax)
#> coord. ref. : WGS 84 / UTM zone 32N (EPSG:32632)
#> source(s)   : memory
#> name        : lyr.1
#> min value   :    34
#> max value   :    67
r_crop(r, aoi, buffer = 10)
#> class       : SpatRaster
#> size        : 6, 6, 1  (nrow, ncol, nlyr)
#> resolution  : 10, 10  (x, y)
#> extent      : 20, 80, 20, 80  (xmin, xmax, ymin, ymax)
#> coord. ref. : WGS 84 / UTM zone 32N (EPSG:32632)
#> source(s)   : memory
#> name        : lyr.1
#> min value   :    23
#> max value   :    78
```
