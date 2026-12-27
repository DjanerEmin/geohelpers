# Read a layer and clip it to an area

Read a layer and clip it to an area

## Usage

``` r
st_read_clip(dsn, layer = NULL, aoi = NULL)
```

## Arguments

- dsn:

  path to a vector file or geodatabase

- layer:

  name of the layer, by default the first one

- aoi:

  optional area to clip to, an sf object or the path to a vector file.
  It is transformed to the CRS of the layer.

## Value

sf object with valid geometries.

## Examples

``` r
file <- fs::file_temp(ext = "gpkg")
p <- sf::st_sfc(sf::st_point(c(0, 0)), sf::st_point(c(500, 0)), crs = 32632)
sf::st_write(sf::st_sf(id = 1:2, geometry = p), file, quiet = TRUE)

st_read_clip(file, aoi = st_square(p[1], 100))
#> Simple feature collection with 1 feature and 1 field
#> Geometry type: POINT
#> Dimension:     XY
#> Bounding box:  xmin: 0 ymin: 0 xmax: 0 ymax: 0
#> Projected CRS: WGS 84 / UTM zone 32N
#>   id        geom
#> 1  1 POINT (0 0)
```
