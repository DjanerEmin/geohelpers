# Do two objects have the same CRS?

Do two objects have the same CRS?

## Usage

``` r
st_crs_equal(x, y)
```

## Arguments

- x, y:

  spatial objects, vector or raster

## Value

`TRUE` or `FALSE`

## Examples

``` r
x <- sf::st_sfc(sf::st_point(c(10, 50)), crs = 4326)
st_crs_equal(x, sf::st_transform(x, 32632))
#> [1] FALSE
```
