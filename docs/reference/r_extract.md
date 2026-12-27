# Extract cell values together with the attributes

Extracts all cells within polygons (or at points) and joins the
attributes of the vector, one row per cell.

## Usage

``` r
r_extract(r, y, ...)
```

## Arguments

- r:

  raster

- y:

  sf object, or the path to a vector file. It is transformed to the CRS
  of the raster.

- ...:

  further arguments to
  [`terra::extract()`](https://rspatial.github.io/terra/reference/extract.html),
  for example `xy = TRUE` or `cells = TRUE`

## Value

Tibble with the row number of `y` (`ID`), the raster values and the
attributes of `y`. Attributes with the same name as another column get
the suffix `_attr`.

## Examples

``` r
r <- terra::rast(nrows = 2, ncols = 2, xmin = 0, xmax = 2, ymin = 0, ymax = 2,
                 crs = "EPSG:32632", vals = 1:4, names = "value")
p <- sf::st_sf(class = c("a", "b"), geometry = sf::st_sfc(
  sf::st_point(c(0.5, 1.5)), sf::st_point(c(1.5, 0.5)), crs = 32632
))
r_extract(r, p)
#> # A tibble: 2 × 3
#>      ID value class
#>   <dbl> <int> <chr>
#> 1     1     1 a    
#> 2     2     4 b    
```
