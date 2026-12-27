# Profiles perpendicular to a line

Draws lines at a right angle to each segment of a line, for example to
get cross sections along a river. The profiles start at the end of each
segment.

## Usage

``` r
st_perpendicular(x, d, segmentize = NULL)
```

## Arguments

- x:

  sf object with lines in a projected CRS

- d:

  length of the profiles on each side, in map units

- segmentize:

  add vertices so that no segment (and so no gap between the profiles)
  is longer than this. `NULL` uses the vertices as they are.

## Value

sf object with the columns `line` (row of `x`), `vertex` and `side`
(`"left"` or `"right"`, seen in the direction of the line). Each profile
starts on the line and points outwards.

## See also

[`profile_extract()`](profile_extract.md)

## Examples

``` r
river <- sf::st_sfc(sf::st_linestring(rbind(c(0, 0), c(0, 30))), crs = 32632)
st_perpendicular(river, d = 5, segmentize = 10)
#> Simple feature collection with 6 features and 3 fields
#> Geometry type: LINESTRING
#> Dimension:     XY
#> Bounding box:  xmin: -5 ymin: 10 xmax: 5 ymax: 30
#> Projected CRS: WGS 84 / UTM zone 32N
#> # A tibble: 6 × 4
#>    line vertex side          geometry
#>   <int>  <int> <chr> <LINESTRING [m]>
#> 1     1      2 left     (0 10, -5 10)
#> 2     1      3 left     (0 20, -5 20)
#> 3     1      4 left     (0 30, -5 30)
#> 4     1      2 right     (0 10, 5 10)
#> 5     1      3 right     (0 20, 5 20)
#> 6     1      4 right     (0 30, 5 30)
```
