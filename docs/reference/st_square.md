# Square around the centre of some features

Makes a region of interest around one or more events. With several
features the centre of their convex hull is used.

## Usage

``` r
st_square(x, radius)
```

## Arguments

- x:

  sf object in a projected CRS

- radius:

  distance from the centre to the sides, in map units

## Value

`sfc` with one polygon.

## Examples

``` r
x <- sf::st_sfc(sf::st_point(c(0, 0)), sf::st_point(c(10, 0)), crs = 32632)
sf::st_bbox(st_square(x, 100))
#> xmin ymin xmax ymax 
#>  -95 -100  105  100 
```
