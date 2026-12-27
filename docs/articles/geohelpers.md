# Get started with geohelpers

``` r

library(geohelpers)
```

geohelpers is a collection of helper functions for remote sensing and
spatial analysis, built on terra and sf. The function names start with
what they work on:

| Prefix | Works on | More in |
|----|----|----|
| `path_*` | file names and folders | [`vignette("files-and-dates")`](../articles/files-and-dates.md) |
| `r_*` | rasters | [`vignette("indices-and-masks")`](../articles/indices-and-masks.md), [`vignette("change-detection")`](../articles/change-detection.md), [`vignette("time-series")`](../articles/time-series.md), [`vignette("classification")`](../articles/classification.md) |
| `st_*` | vectors | [`vignette("vectors")`](../articles/vectors.md) |
| `profile_*` | profiles along lines | [`vignette("profiles")`](../articles/profiles.md) |
| `fuzzy_*`, `ahp_*` | scores and weights | [`vignette("multi-criteria")`](../articles/multi-criteria.md) |

## A short example

An image with a red and a near infrared band. The right half is covered
with vegetation, the left half is bare soil. All data in the vignettes
is simulated.

``` r

red <- matrix(rep(c(0.20, 0.04), each = 200), 20)
nir <- matrix(rep(c(0.25, 0.40), each = 200), 20)
image <- c(terra::rast(red), terra::rast(nir))
terra::crs(image) <- "EPSG:32632"
names(image) <- c("red", "nir")
```

Most functions take a raster first and return a raster, so they fit into
a pipe. From the image to polygons of the vegetation:

``` r

image |>
  r_vi("NDVI") |>
  r_harden(threshold = 0.5, above = TRUE) |>
  r_vectorize()
#> Simple feature collection with 1 feature and 1 field
#> Geometry type: POLYGON
#> Dimension:     XY
#> Bounding box:  xmin: 10 ymin: 0 xmax: 20 ymax: 20
#> Projected CRS: WGS 84 / UTM zone 32N
#>   NDVI                       geometry
#> 1    1 POLYGON ((10 20, 20 20, 20 ...
```

## Conventions

**Input.** Raster functions take a `SpatRaster`, a file name, or an old
`Raster*` object. Arguments for an area (`aoi`) take an sf object or a
file name and are transformed to the right CRS.

**Writing to disk.** Functions with `...` pass it to
[`terra::writeRaster()`](https://rspatial.github.io/terra/reference/writeRaster.html):

``` r

r_vi(image, "NDVI", filename = "ndvi.tif", overwrite = TRUE)
```

**Masks.** Cells with a value are “in”, `NA` cells are “out”.

**Paths.** No function has a default data folder. You always give the
path.
