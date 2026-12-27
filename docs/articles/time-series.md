# Time series

``` r

library(geohelpers)
```

Vegetation changes with the season. To find a disturbance, the normal
course of the year has to be removed first.

## Simulated series

Four years of monthly NDVI for a forest with 20 x 20 cells. From June
2020 on, the vegetation in one corner declines.

``` r

dates <- seq(as.Date("2018-01-15"), as.Date("2021-12-15"), by = "month")
season <- 0.6 + 0.2 * cos(2 * pi * (as.numeric(dates) - 200) / 365.25)
decline <- pmax(as.numeric(dates - as.Date("2020-06-01")), 0) / 365.25 * 0.2

sick <- matrix(0, 20, 20)
sick[1:8, 1:8] <- 1

ndvi <- purrr::map(seq_along(dates), \(i) {
  terra::rast(season[i] - decline[i] * sick + rnorm(400, sd = 0.02))
}) |>
  terra::rast()
terra::crs(ndvi) <- "EPSG:32632"
names(ndvi) <- dates
```

With real images, [`path_date()`](../reference/path_date.md) gives you
the dates of the files, see
[`vignette("files-and-dates")`](../articles/files-and-dates.md).

## One cell

[`fit_harmonic()`](../reference/fit_harmonic.md) fits a yearly cycle.
Here it only sees the first two years, which were normal.
[`predict_harmonic()`](../reference/fit_harmonic.md) continues the
curve.

``` r

value <- unlist(ndvi[3, 3], use.names = FALSE)
normal <- dates < as.Date("2020-01-01")

fit <- fit_harmonic(value[normal], dates[normal])
round(unlist(fit[c("mean", "amplitude", "phase")]), 2)
#>      mean amplitude     phase 
#>      0.60      0.20      3.48

expected <- predict_harmonic(fit, dates)
```

``` r

library(ggplot2)

series <- data.frame(
  date = rep(dates, 2),
  ndvi = c(value, expected),
  type = rep(c("observed", "expected"), each = length(dates))
)
ends <- series[series$date == max(dates), ]

ggplot(series, aes(date, ndvi, colour = type)) +
  geom_line(linewidth = 0.8) +
  geom_text(
    data = ends, aes(label = type), colour = "grey30", hjust = -0.1, size = 3.5
  ) +
  scale_colour_manual(
    values = c(observed = "#C95C35", expected = "#0A7575"), guide = "none"
  ) +
  scale_x_date(expand = expansion(mult = c(0.02, 0.15))) +
  labs(x = NULL, y = "NDVI") +
  theme_minimal() +
  theme(panel.grid.minor = element_blank())
```

![](time-series_files/figure-html/unnamed-chunk-4-1.png)

## All cells

[`r_harmonic()`](../reference/r_harmonic.md) and
[`r_harmonic_predict()`](../reference/r_harmonic.md) do the same for a
raster.

``` r

model <- r_harmonic(ndvi[[normal]], dates[normal])
summer <- which(format(dates, "%Y-%m") %in% c("2021-06", "2021-07", "2021-08"))

deviation <- ndvi[[summer]] - r_harmonic_predict(model, dates[summer])
terra::plot(
  terra::mean(deviation), col = hcl.colors(51, "Green-Brown", rev = TRUE),
  range = c(-0.35, 0.35), axes = FALSE, main = "NDVI in summer 2021 minus expected"
)
```

![](time-series_files/figure-html/unnamed-chunk-5-1.png)

## Without a model

If the series is short, compare each cell with the mean of a reference
area at the same date. [`r_anomaly()`](../reference/r_anomaly.md) does
this for all layers. The season has the same effect on all cells, so it
disappears.

``` r

healthy <- sf::st_sfc(sf::st_point(c(15, 5)), crs = 32632) |> st_square(4)
anomaly <- r_anomaly(ndvi, aoi = healthy)
round(unlist(anomaly[3, 3][c(1, 24, 48)]), 2)
#> 2018-01-15 2019-12-15 2021-12-15 
#>       0.01      -0.01      -0.30
```

[`r_extreme()`](../reference/r_anomaly.md) marks the lowest (or highest)
cells of each layer. The sum shows where this happens again and again:

``` r

low <- r_extreme(ndvi, prob = 0.1)
terra::plot(
  sum(low), col = hcl.colors(50, "Greens 3", rev = TRUE), axes = FALSE,
  main = "number of months among the lowest 10 %"
)
```

![](time-series_files/figure-html/unnamed-chunk-7-1.png)

## When did it start?

[`fit_breakpoints()`](../reference/fit_breakpoints.md) fits a line with
`n` breaks. It needs the package segmented. Remove the season first,
otherwise the breaks follow the seasons. The search starts from random
values, so set a seed.

``` r

set.seed(1)
fit_breakpoints(value - expected, dates, n = 1)
#> # A tibble: 1 × 2
#>   date          value
#>   <date>        <dbl>
#> 1 2020-05-15 -0.00808
```

[`r_breakpoints()`](../reference/fit_breakpoints.md) does this for each
cell. It is slow, so try it on a small area first. The dates come back
as days since 1970-01-01.

``` r

corner <- terra::ext(0, 4, 16, 20)
residuals <- ndvi - r_harmonic_predict(model, dates)

breaks <- r_breakpoints(terra::crop(residuals, corner), dates, n = 1)
summary(as.Date(terra::values(breaks$date_1)[, 1]))
#>         Min.      1st Qu.       Median         Mean      3rd Qu.         Max. 
#> "2020-05-03" "2020-05-21" "2020-06-14" "2020-06-09" "2020-06-17" "2020-08-07"
```

The simulated decline starts on 2020-06-01.
