# Bounding box as polygon or in another CRS

Bounding box as polygon or in another CRS

## Usage

``` r
st_bbox_as_sfc(x)

st_bbox_transform(x, crs)
```

## Arguments

- x:

  any object with a bounding box, see
  [`sf::st_bbox()`](https://r-spatial.github.io/sf/reference/st_bbox.html)

- crs:

  target CRS

## Value

`st_bbox_as_sfc()` returns the bounding box as a polygon,
`st_bbox_transform()` a bbox which covers the original one in the new
CRS.

## Examples

``` r
x <- sf::st_sfc(sf::st_point(c(10, 50)), sf::st_point(c(12, 51)), crs = 4326)
st_bbox_as_sfc(x)
#> Geometry set for 1 feature 
#> Geometry type: POLYGON
#> Dimension:     XY
#> Bounding box:  xmin: 10 ymin: 50 xmax: 12 ymax: 51
#> Geodetic CRS:  WGS 84
#> POLYGON ((10 50, 12 50, 12 51, 10 51, 10 50))
st_bbox_transform(x, 32632)
#>      xmin      ymin      xmax      ymax 
#>  570168.9 5539109.8  714984.2 5654109.2 
```
