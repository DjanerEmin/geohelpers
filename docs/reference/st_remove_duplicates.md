# Remove duplicated geometries

Keeps the first feature of each geometry, with its attributes. Only
exact copies are removed (same coordinates in the same order).

## Usage

``` r
st_remove_duplicates(x)
```

## Arguments

- x:

  sf or sfc object

## Value

Same type as `x`.

## Examples

``` r
p <- sf::st_sfc(sf::st_point(c(0, 0)), sf::st_point(c(0, 0)), sf::st_point(c(1, 1)))
st_remove_duplicates(sf::st_sf(id = 1:3, geometry = p))
#> Simple feature collection with 2 features and 1 field
#> Geometry type: POINT
#> Dimension:     XY
#> Bounding box:  xmin: 0 ymin: 0 xmax: 1 ymax: 1
#> CRS:           NA
#>   id    geometry
#> 1  1 POINT (0 0)
#> 3  3 POINT (1 1)
```
