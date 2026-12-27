# Read a KML or KMZ file

Reads all layers of the file.

## Usage

``` r
st_read_kml(file)
```

## Arguments

- file:

  path to a `.kml` or `.kmz` file

## Value

sf object. If the layers have different attributes, only the common ones
are kept.

## Examples

``` r
file <- fs::file_temp(ext = "kml")
p <- sf::st_sf(Name = "a", geometry = sf::st_sfc(sf::st_point(c(10, 50)), crs = 4326))
sf::st_write(p, file, quiet = TRUE)
st_read_kml(file)
#> Simple feature collection with 1 feature and 2 fields
#> Geometry type: POINT
#> Dimension:     XY
#> Bounding box:  xmin: 10 ymin: 50 xmax: 10 ymax: 50
#> Geodetic CRS:  WGS 84
#> # A tibble: 1 × 3
#>   Name  Description    geometry
#>   <chr> <chr>       <POINT [°]>
#> 1 a     ""              (10 50)
```
