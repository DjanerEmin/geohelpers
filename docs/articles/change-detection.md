# Change detection

``` r

library(geohelpers)
```

Three ways to compare images of different dates: the change of one
index, change vectors in two bands, and a check over three dates.

## Simulated images

Three images with a red and a near infrared band. One area is cleared
between the first and the second date, another one between the second
and the third. The second image is also darker as a whole, as it happens
with another sun angle.

``` r

simulate <- function(cleared = list(), light = 1) {
  red <- matrix(rnorm(3600, 0.05, 0.005), 60)
  nir <- matrix(rnorm(3600, 0.40, 0.03), 60)
  for (a in cleared) {
    red[a$row, a$col] <- red[a$row, a$col] + 0.10
    nir[a$row, a$col] <- nir[a$row, a$col] - 0.18
  }
  r <- c(terra::rast(red), terra::rast(nir)) * light
  terra::crs(r) <- "EPSG:32632"
  stats::setNames(r, c("red", "nir"))
}
first_area <- list(row = 10:25, col = 8:28)
second_area <- list(row = 35:50, col = 35:52)

t1 <- simulate()
t2 <- simulate(list(first_area), light = 0.9)
t3 <- simulate(list(first_area, second_area))
```

## Change in one band

[`r_change()`](../reference/r_change.md) has three methods. The
difference `t2 - t1` is easy to read, but it also contains the change in
light. The residuals of a linear model between the images remove it, as
long as most of the area has not changed.

``` r

change <- c(
  r_change(t1$nir, t2$nir, "difference"),
  r_change(t1$nir, t2$nir, "relative"),
  r_change(t1$nir, t2$nir, "residuals")
)
names(change) <- c("difference", "relative", "residuals")

# mean of the cells without a real change
unchanged <- terra::rast(t1, nlyrs = 1, vals = 1)
unchanged[first_area$row, first_area$col] <- NA
terra::global(terra::mask(change, unchanged), "mean", na.rm = TRUE) |>
  round(3)
#>              mean
#> difference -0.040
#> relative   -0.094
#> residuals   0.015
```

The residuals have a mean of 0 over the whole image. If a large part has
changed, the unchanged cells therefore get a value above 0.

## Change vectors

[`r_cva()`](../reference/r_cva.md) uses two bands at once. The magnitude
tells how strong the change is, the angle tells what kind of change it
is. With red as the first and near infrared as the second band:

| Angle | Meaning                 |
|-------|-------------------------|
| 0     | near infrared increases |
| 90    | red increases           |
| 180   | near infrared decreases |
| 270   | red decreases           |

Loss of vegetation (more red, less near infrared) is between 90 and 180,
growth is between 270 and 360.

``` r

cva <- r_cva(t1, t3)
terra::plot(
  cva$magnitude, col = hcl.colors(50, "Greens 3", rev = TRUE), axes = FALSE,
  main = "magnitude of the change"
)
```

![](change-detection_files/figure-html/unnamed-chunk-4-1.png)

[`otsu()`](../reference/otsu.md) separates change from noise:

``` r

threshold <- otsu(cva$magnitude)
threshold
#> [1] 0.1204347
```

``` r

plot_cva(r_cva(t1, t3, threshold = threshold))
```

![](change-detection_files/figure-html/unnamed-chunk-6-1.png)

Nearly all strong changes point in the direction of vegetation loss. The
few points near 0 and 180 are noise in the near infrared band. Another
option for the threshold is `tmf`, a factor for the median magnitude.

## Polygons of the change

``` r

cva$magnitude |>
  r_harden(threshold, above = TRUE) |>
  r_mask_patches(patch_size = 10) |>
  r_mask_fill(hole_size = 10) |>
  r_vectorize()
#> Simple feature collection with 2 features and 1 field
#> Geometry type: POLYGON
#> Dimension:     XY
#> Bounding box:  xmin: 7 ymin: 9 xmax: 52 ymax: 51
#> Projected CRS: WGS 84 / UTM zone 32N
#>     magnitude                       geometry
#> 1           1 POLYGON ((52 26, 52 10, 48 ...
#> 1.1         1 POLYGON ((28 51, 28 35, 7 3...
```

## Three dates

With a third date you can check a change map.
[`r_change_reliability()`](../reference/r_change_reliability.md) counts
in how many of the periods 1-2, 2-3 and 1-3 a change was found.

``` r

change_map <- function(a, b) {
  m <- r_cva(a, b)$magnitude
  r_harden(m, otsu(m), above = TRUE, other = 0)
}

reliability <- r_change_reliability(
  first = change_map(t1, t2),
  second = change_map(t2, t3),
  total = change_map(t1, t3)
)
terra::freq(reliability)[, c("value", "count")]
#>                value count
#> 1 reliable no change  2566
#> 2           doubtful   388
#> 3    reliable change   627
#> 4  unreliable change    19
```

``` r

terra::plot(
  reliability, col = c("#E6E4DF", "#D1A24A", "#C95C35", "#4E6E8E"),
  axes = FALSE, mar = c(1, 1, 1, 11)
)
```

![](change-detection_files/figure-html/unnamed-chunk-9-1.png)

Both cleared areas are found in two periods, so they are “reliable
change”. The function only counts. A change which goes back to the first
state, such as a cloud in the second image, is also found in two
periods. Check `total` to tell the two apart.
