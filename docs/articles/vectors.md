# Working with vectors

``` r

library(geohelpers)
```

Small helpers around sf: read and clip layers, build areas of interest,
check the CRS, and combine vectors with rasters.

## Example data

Five plots with a tree species, one of them entered twice:

``` r

plots <- sf::st_sf(
  id = 1:6,
  species = c("beech", "spruce", "oak", "beech", "pine", "pine"),
  geometry = sf::st_sfc(
    sf::st_point(c(100, 100)), sf::st_point(c(300, 150)),
    sf::st_point(c(220, 320)), sf::st_point(c(900, 900)),
    sf::st_point(c(400, 400)), sf::st_point(c(400, 400)),
    crs = 32632
  )
)
plots <- st_remove_duplicates(plots)
nrow(plots)
#> [1] 5
```

## Areas of interest

[`st_square()`](../reference/st_square.md) makes a square around the
centre of one or more features,
[`st_bbox_as_sfc()`](../reference/st_bbox_as_sfc.md) turns the bounding
box into a polygon.

``` r

aoi <- st_square(plots[1:3, ], radius = 250)

plot(c(st_bbox_as_sfc(plots), aoi), border = c("grey60", "#C95C35"), lwd = 2)
plot(sf::st_geometry(plots), add = TRUE, pch = 19, col = "#0A7575")
```

![](vectors_files/figure-html/unnamed-chunk-3-1.png)

The grey box is the bounding box of all plots, the coloured one the
square around the first three.

## Coordinate systems

``` r

geographic <- sf::st_transform(plots, 4326)
st_crs_equal(plots, geographic)
#> [1] FALSE

st_bbox_transform(geographic, 32632)
#>      xmin      ymin      xmax      ymax 
#> 100.00000  99.99901 900.00000 900.00889
```

[`utm_zone()`](../reference/utm_zone.md) finds the right UTM zone for
coordinates or spatial objects, with `epsg = TRUE` as a code for
[`sf::st_transform()`](https://r-spatial.github.io/sf/reference/st_transform.html).

``` r

utm_zone(x = c(11, 5, -70), y = c(48, 60, -33))
#> [1] "32N" "32N" "19S"
utm_zone(geographic, epsg = TRUE)
#> [1] 32631
```

The second point is in the south-west of Norway, where zone 32 is wider
than usual.

## Read files

[`st_read_clip()`](../reference/st_read_clip.md) reads a layer, repairs
the geometries and clips it. The area can have another CRS.

``` r

file <- fs::file_temp(ext = "gpkg")
sf::st_write(plots, file, quiet = TRUE)

st_read_clip(file, aoi = sf::st_transform(aoi, 4326))$species
#> [1] "beech"  "spruce" "oak"    "pine"
```

[`st_read_kml()`](../reference/st_read_kml.md) reads all layers of a KML
or KMZ file:

``` r

kml <- fs::file_temp(ext = "kml")
sf::st_write(
  sf::st_sf(Name = geographic$species, geometry = sf::st_geometry(geographic)),
  kml, quiet = TRUE
)
st_read_kml(kml)$Name
#> [1] "beech"  "spruce" "oak"    "beech"  "pine"
```

## Vectors and rasters

[`r_crop()`](../reference/r_crop.md) transforms the area to the CRS of
the raster and can add a buffer.

``` r

elevation <- terra::rast(
  nrows = 100, ncols = 100, xmin = 0, xmax = 1000, ymin = 0, ymax = 1000,
  crs = "EPSG:32632"
) |>
  terra::init("y")
names(elevation) <- "elevation"

small <- r_crop(elevation, plots[1:3, ], buffer = 50)
dim(small)
#> [1] 32 30  1
```

[`r_extract()`](../reference/r_extract.md) returns the cell values
together with the attributes:

``` r

r_extract(elevation, plots)
#> # A tibble: 5 × 4
#>      ID elevation    id species
#>   <dbl>     <dbl> <int> <chr>  
#> 1     1        95     1 beech  
#> 2     2       145     2 spruce 
#> 3     3       315     3 oak    
#> 4     4       895     4 beech  
#> 5     5       395     5 pine
```

[`r_hasdata_layer()`](../reference/r_hasdata_cell.md) and
[`r_hasdata_cell()`](../reference/r_hasdata_cell.md) tell where there is
any data, for example to skip empty images after cropping:

``` r

images <- c(elevation, terra::init(elevation, NA), elevation * 2)
r_hasdata_layer(images)
#> [1] 1 3
length(r_hasdata_cell(images))
#> [1] 10000
```
