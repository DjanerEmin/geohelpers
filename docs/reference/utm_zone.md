# UTM zone

Finds the UTM zone, including the exceptions for Norway and Svalbard.

## Usage

``` r
utm_zone(x, y = NULL, epsg = FALSE)
```

## Arguments

- x:

  longitude, or a spatial object (sf or raster), of which the centre is
  used

- y:

  latitude, if `x` is a longitude

- epsg:

  return the EPSG code (WGS 84 / UTM) instead of the name?

## Value

Character vector such as `"32N"`, or integer EPSG codes if
`epsg = TRUE`. `NA` outside of 80 degrees south to 84 degrees north.

## Examples

``` r
utm_zone(11, 48)
#> [1] "32N"
utm_zone(11, 48, epsg = TRUE)
#> [1] 32632

x <- sf::st_sfc(sf::st_point(c(-70, -33)), crs = 4326)
utm_zone(x)
#> [1] "19S"
```
