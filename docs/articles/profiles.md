# Profiles along lines

``` r

library(geohelpers)
```

Cross sections at a right angle to a line, for example to find the upper
edge of a river bank and to measure how steep it is.

## A simulated valley

The river bed is 3 m wide on each side of the centre line. Then the bank
rises by 10 m over a distance of 20 m. The upper edge is therefore 23 m
from the river.

``` r

river <- sf::st_sfc(
  sf::st_linestring(rbind(c(60, 0), c(75, 80), c(60, 160), c(80, 240))),
  crs = 32632
)
dem <- terra::rast(
  nrows = 300, ncols = 160, xmin = -10, xmax = 150, ymin = -30, ymax = 270,
  crs = "EPSG:32632"
) |>
  terra::distance(terra::vect(river)) |>
  terra::app(\(d) approx(c(0, 3, 23, 200), c(0, 0, 10, 12), xout = d)$y)

dem <- dem + terra::init(dem, \(n) rnorm(n, sd = 0.05))
names(dem) <- "z"
```

## Draw the profiles

[`st_perpendicular()`](../reference/st_perpendicular.md) draws a profile
to each side at the end of every segment. `segmentize` adds more
vertices first.

``` r

profiles <- st_perpendicular(river, d = 45, segmentize = 30)
head(profiles, 3)
#> Simple feature collection with 3 features and 3 fields
#> Geometry type: LINESTRING
#> Dimension:     XY
#> Bounding box:  xmin: 20.77075 ymin: 26.66667 xmax: 75 ymax: 88.29298
#> Projected CRS: WGS 84 / UTM zone 32N
#> # A tibble: 3 × 4
#>    line vertex side                          geometry
#>   <int>  <int> <chr>                 <LINESTRING [m]>
#> 1     1      2 left  (65 26.66667, 20.77075 34.95965)
#> 2     1      3 left  (70 53.33333, 25.77075 61.62632)
#> 3     1      4 left        (75 80, 30.77075 88.29298)

terra::plot(dem, col = hcl.colors(50, "Greens 3", rev = TRUE), axes = FALSE)
plot(river, add = TRUE, col = "#4E6E8E", lwd = 3)
plot(sf::st_geometry(profiles), add = TRUE, col = "#C95C35")
```

![](profiles_files/figure-html/unnamed-chunk-3-1.png)

Left and right are seen in the direction of the line.

## Heights along the profiles

[`profile_extract()`](../reference/profile_extract.md) samples the
raster, by default once per cell size.

``` r

heights <- profile_extract(dem, profiles)
head(heights, 3)
#> # A tibble: 3 × 8
#>   profile  line vertex side  distance     x     y      z
#>     <int> <int>  <int> <chr>    <dbl> <dbl> <dbl>  <dbl>
#> 1       1     1      2 left         0  65    26.7 0.0810
#> 2       1     1      2 left         1  64.0  26.9 0.0428
#> 3       1     1      2 left         2  63.0  27.0 0.0233
```

## Edge and slope

[`profile_break()`](../reference/profile_break.md) looks for the
strongest curvature, [`profile_slope()`](../reference/profile_slope.md)
gives the average slope between the start and a distance.

``` r

result <-
  split(heights, heights$profile) |>
  purrr::map(\(p) {
    tibble::tibble(
      profile = p$profile[1],
      side = p$side[1],
      top = profile_break(p$z, p$distance),
      foot = profile_break(p$z, p$distance, type = "concave"),
      slope = profile_slope(p$z, p$distance, to = 23)
    )
  }) |>
  purrr::list_rbind()

summary(result[c("top", "foot", "slope")])
#>       top             foot          slope      
#>  Min.   :21.96   Min.   :2.97   Min.   :38.42  
#>  1st Qu.:22.97   1st Qu.:3.06   1st Qu.:42.61  
#>  Median :23.04   Median :3.96   Median :43.15  
#>  Mean   :23.12   Mean   :3.55   Mean   :42.63  
#>  3rd Qu.:23.04   3rd Qu.:3.96   3rd Qu.:43.36  
#>  Max.   :25.02   Max.   :3.96   Max.   :43.64
```

One profile with both points:

``` r

library(ggplot2)

p <- heights[heights$profile == 3, ]
edges <- data.frame(
  distance = c(result$foot[3], result$top[3]),
  label = c("foot", "top")
)
edges$z <- approx(p$distance, p$z, edges$distance)$y

ggplot(p, aes(distance, z)) +
  geom_line(colour = "#0A7575", linewidth = 0.8) +
  geom_point(data = edges, colour = "#C95C35", size = 3) +
  geom_text(data = edges, aes(label = label), colour = "grey30", vjust = -1.2) +
  scale_y_continuous(limits = c(NA, 12)) +
  labs(x = "distance from the river (m)", y = "height (m)") +
  theme_minimal() +
  theme(panel.grid.minor = element_blank())
```

![](profiles_files/figure-html/unnamed-chunk-6-1.png)

The spline smooths the corners, so the result can be off by a metre or
two. A higher `df` follows the heights more closely, but also the noise.

## Rows around a maximum

[`slice_around_max()`](../reference/slice_around_max.md) keeps the rows
close to the highest value of a column, for example to look at the
surroundings of the steepest place.

``` r

p$rise <- c(NA, diff(p$z))
slice_around_max(p[c("distance", "z", "rise")], "rise", n = 1)
#> # A tibble: 3 × 3
#>   distance     z  rise
#>      <dbl> <dbl> <dbl>
#> 1       13  4.37 0.449
#> 2       14  5.02 0.651
#> 3       15  5.47 0.453
```
