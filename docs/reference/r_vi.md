# Spectral indices

Calculates one or more spectral indices. The bands are found by the
layer names of `r` (see [`bandnames()`](bandnames.md)) or given in
`bands`. Run `r_vi()` without arguments to see which indices are
available.

## Usage

``` r
r_vi(r, indices = NULL, bands = NULL, scale = 1, ...)
```

## Arguments

- r:

  raster with one layer per band

- indices:

  character vector of indices. `NULL` calculates all indices for which
  the bands are available.

- bands:

  named vector with the layer (number or name) of each band, for example
  `c(red = 3, nir = 8)`. It overrides the layer names of `r`.

- scale:

  the values are divided by this number first. Use `10000` for
  reflectance stored as integer. It only matters for RDVI, the other
  indices are ratios.

- ...:

  passed to
  [`terra::writeRaster()`](https://rspatial.github.io/terra/reference/writeRaster.html)

## Value

Raster with one layer per index. Without `r`, the names of the available
indices.

## Details

|       |                                                 |
|-------|-------------------------------------------------|
| Index | Formula                                         |
| CIG   | nir / green - 1                                 |
| CVI   | nir \* red / green^2                            |
| DSWI  | (nir + green) / (swir1 + red)                   |
| GLI   | (2 green - red - blue) / (2 green + red + blue) |
| NBR   | (nir - swir2) / (nir + swir2)                   |
| NDMI  | (nir - swir1) / (nir + swir1)                   |
| NDVI  | (nir - red) / (nir + red)                       |
| NDYI  | (green - blue) / (green + blue)                 |
| NGRDI | (green - red) / (green + red)                   |
| RDVI  | (nir - red) / sqrt(nir + red)                   |
| RGI   | red / green                                     |

`swir1` is the band at about 1.6 um (Sentinel-2 B11) and `swir2` the one
at about 2.2 um (B12). With the names of `bandnames("s2")`, `nir` is
`NIR1` (B8).

## Examples

``` r
r_vi()
#>  [1] "CIG"   "CVI"   "DSWI"  "GLI"   "NBR"   "NDMI"  "NDVI"  "NDYI"  "NGRDI"
#> [10] "RDVI"  "RGI"  

r <- terra::rast(nrows = 2, ncols = 2, nlyrs = 4, vals = 1:16)
names(r) <- bandnames("rgbnir")
r_vi(r, "NDVI")
#> class       : SpatRaster
#> size        : 2, 2, 1  (nrow, ncol, nlyr)
#> resolution  : 180, 90  (x, y)
#> extent      : -180, 180, -90, 90  (xmin, xmax, ymin, ymax)
#> coord. ref. : lon/lat WGS 84 (CRS84) (OGC:CRS84)
#> source(s)   : memory
#> name        :     NDVI
#> min value   :      0.6
#> max value   : 0.857143

# without layer names
r_vi(terra::rast(r, vals = 1:16), "NDVI", bands = c(red = 1, nir = 4))
#> class       : SpatRaster
#> size        : 2, 2, 1  (nrow, ncol, nlyr)
#> resolution  : 180, 90  (x, y)
#> extent      : -180, 180, -90, 90  (xmin, xmax, ymin, ymax)
#> coord. ref. : lon/lat WGS 84 (CRS84) (OGC:CRS84)
#> source(s)   : memory
#> name        :     NDVI
#> min value   :      0.6
#> max value   : 0.857143
```
