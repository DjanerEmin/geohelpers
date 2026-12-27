# Multi-criteria evaluation

``` r

library(geohelpers)
```

Which places are suitable? A multi-criteria evaluation gives each factor
a score from 0 to 1, weights the factors and adds them up. The example
looks for a site for a small solar field. It should be flat, close to a
road and on open land.

## Simulated factors

``` r

grid <- terra::rast(
  nrows = 80, ncols = 80, xmin = 0, xmax = 4000, ymin = 0, ymax = 4000,
  crs = "EPSG:32632"
)
surface <- function(window) {
  terra::init(grid, \(n) rnorm(n)) |>
    terra::focal(w = window, fun = "mean", na.rm = TRUE) |>
    terra::focal(w = window, fun = "mean", na.rm = TRUE) |>
    terra::scale()
}

slope <- abs(surface(21)) * 8
road <- sf::st_sfc(
  sf::st_linestring(rbind(c(0, 800), c(1800, 1600), c(4000, 3400))),
  crs = 32632
)
distance <- terra::distance(grid, terra::vect(road))
landcover <- r_reclassify_threshold(surface(15), c(-0.5, 0.8), becomes = 1:3)
```

The land cover classes are 1 = forest, 2 = meadow and 3 = arable land.

## Scores from 0 to 1

[`fuzzy_membership()`](../reference/fuzzy_membership.md) has four
shapes:

``` r

library(ggplot2)

x <- seq(0, 10, by = 0.1)
shapes <- rbind(
  data.frame(shape = "linear", x, y = fuzzy_membership(x, "linear", c(3, 8))),
  data.frame(shape = "triangular", x, y = fuzzy_membership(x, "triangular", c(2, 5, 8))),
  data.frame(shape = "trapezoid", x, y = fuzzy_membership(x, "trapezoid", c(1, 3, 6, 9))),
  data.frame(shape = "normal", x, y = fuzzy_membership(x, "normal", c(5, 1.5)))
)
ggplot(shapes, aes(x, y)) +
  geom_line(colour = "#0A7575", linewidth = 0.8) +
  facet_wrap(~shape) +
  labs(x = "value", y = "score") +
  theme_minimal() +
  theme(panel.grid.minor = element_blank())
```

![](multi-criteria_files/figure-html/unnamed-chunk-3-1.png)

Slopes up to 3 degrees are perfect and those above 12 are not suitable.
The site should not be directly at the road, but not further away than
1500 m. The classes of the land cover get their scores directly.

``` r

factors <- c(
  fuzzy_membership(slope, "linear", breaks = c(3, 12)),
  fuzzy_membership(distance, "trapezoid", breaks = c(20, 100, 500, 1500)),
  terra::classify(landcover, cbind(1:3, c(0, 1, 0.6)))
)
names(factors) <- c("slope", "road", "landcover")
terra::plot(
  factors, col = hcl.colors(50, "Greens 3", rev = TRUE), axes = FALSE, nc = 3,
  mar = c(1, 1, 2, 4)
)
```

![](multi-criteria_files/figure-html/unnamed-chunk-4-1.png)

## Weights

Compare the factors in pairs, from 1 (equally important) to 9 (much more
important). The row is compared with the column: slope is 3 times as
important as the road.

``` r

comparison <- matrix(
  c(
    1,     3,     2,
    1 / 3, 1,     1 / 2,
    1 / 2, 2,     1
  ),
  nrow = 3, byrow = TRUE,
  dimnames = rep(list(names(factors)), 2)
)
ahp <- ahp_weights(comparison)
round(ahp$weights, 2)
#>     slope      road landcover 
#>      0.54      0.16      0.30
round(ahp$consistency, 3)
#> [1] 0.008
```

The consistency ratio is below 0.1, so the comparisons do not contradict
each other.

## Suitability

``` r

score <- r_weighted_sum(factors, ahp$weights)
```

In a sum, a good factor can make up for a bad one. Forest is not allowed
at all here, so it is masked out:

``` r

score <- terra::mask(score, landcover, maskvalues = 1)
terra::plot(
  score, col = hcl.colors(50, "Greens 3", rev = TRUE), axes = FALSE,
  main = "suitability"
)
terra::lines(terra::vect(road), col = "#C95C35", lwd = 2)
```

![](multi-criteria_files/figure-html/unnamed-chunk-7-1.png)

The best sites with at least 5 ha (20 cells):

``` r

sites <-
  score |>
  r_harden(0.9, above = TRUE) |>
  r_mask_patches(patch_size = 20) |>
  r_vectorize()

sites$area_ha <- as.numeric(sf::st_area(sites)) / 10000
sites$score <- terra::extract(score, terra::vect(sites), fun = "mean", ID = FALSE)$score
sf::st_drop_geometry(sites)[order(-sites$area_ha), c("area_ha", "score")] |>
  round(2) |>
  head(5)
#>     area_ha score
#> 1.8   98.25  0.96
#> 1.3   32.25  0.96
#> 1     19.00  0.93
#> 1.1   15.75  0.97
#> 1.4   12.25  0.98
```
