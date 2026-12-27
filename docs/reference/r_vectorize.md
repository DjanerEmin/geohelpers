# Convert a classified raster to polygons

One polygon for each connected area with the same value.

## Usage

``` r
r_vectorize(r)
```

## Arguments

- r:

  raster with one layer

## Value

sf object with valid polygons and the cell value as attribute.

## Examples

``` r
r_vectorize(terra::rast(matrix(c(1, 2, 1), 1), crs = "EPSG:32632"))
#> Simple feature collection with 3 features and 1 field
#> Geometry type: POLYGON
#> Dimension:     XY
#> Bounding box:  xmin: 0 ymin: 0 xmax: 3 ymax: 1
#> Projected CRS: WGS 84 / UTM zone 32N
#>     lyr.1                       geometry
#> 1       1 POLYGON ((1 1, 1 0, 0 0, 0 ...
#> 1.1     1 POLYGON ((3 1, 3 0, 2 0, 2 ...
#> 2       2 POLYGON ((1 1, 2 1, 2 0, 1 ...
```
