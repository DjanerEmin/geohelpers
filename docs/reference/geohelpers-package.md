# geohelpers: helper functions for raster, vector and time series analysis

The functions are grouped by prefix:

## Details

- `path_*`: search, split and build file names, read dates and tiles
  from them

- `r_*`: work on rasters (`SpatRaster`)

- `st_*`: work on vectors (`sf`)

- `profile_*`: elevation profiles along lines

- `fit_*` / `predict_*`: models for a single time series

## Rasters as input

Every `r_*` function takes a `SpatRaster`, a file name, or an old
`Raster*` object, and returns a `SpatRaster`.

## Writing to disk

Functions with `...` pass it to
[`terra::writeRaster()`](https://rspatial.github.io/terra/reference/writeRaster.html).
Give at least `filename` to write the result, for example
`filename = "ndvi.tif", overwrite = TRUE`.

## Author

**Maintainer**: PLACEHOLDER-FIRST PLACEHOLDER-LAST
<placeholder@example.com>

Authors:

- PLACEHOLDER-FIRST PLACEHOLDER-LAST <placeholder@example.com>
