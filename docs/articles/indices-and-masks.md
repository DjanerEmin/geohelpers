# Spectral indices and masks

``` r

library(geohelpers)
```

From an image to a clean forest mask: calculate an index, find a
threshold, remove the noise and turn the result into polygons.

## A simulated image

A smooth random surface decides where the forest is. The bands follow
from it, with some noise.

``` r

grid <- terra::rast(
  nrows = 80, ncols = 80, xmin = 0, xmax = 800, ymin = 0, ymax = 800,
  crs = "EPSG:32632"
)
noise <- function(sd) terra::init(grid, \(n) rnorm(n, sd = sd))

# two passes of the filter give smooth shapes
surface <-
  noise(1) |>
  terra::focal(w = 15, fun = "mean", na.rm = TRUE) |>
  terra::focal(w = 15, fun = "mean", na.rm = TRUE)
forest <- surface > 0

image <- c(
  blue = 0.05 - 0.02 * forest + noise(0.004),
  green = 0.08 - 0.03 * forest + noise(0.005),
  red = 0.10 - 0.06 * forest + noise(0.015),
  nir = 0.25 + 0.15 * forest + noise(0.06),
  swir1 = 0.25 - 0.12 * forest + noise(0.02),
  swir2 = 0.18 - 0.11 * forest + noise(0.02)
)
```

## Indices

Without arguments, [`r_vi()`](../reference/r_vi.md) lists the available
indices. The formulas are in [`?r_vi`](../reference/r_vi.md).

``` r

r_vi()
#>  [1] "CIG"   "CVI"   "DSWI"  "GLI"   "NBR"   "NDMI"  "NDVI"  "NDYI"  "NGRDI"
#> [10] "RDVI"  "RGI"
```

The bands are found by the layer names. For Sentinel-2 stacks with 10
bands, set them with `names(r) <- bandnames("s2")`. If the layers have
other names, use `bands = c(red = 3, nir = 7)`.

``` r

vi <- r_vi(image, c("NDVI", "NDMI", "NBR"))
terra::plot(
  vi, col = hcl.colors(50, "Greens 3", rev = TRUE), axes = FALSE, nc = 3,
  mar = c(1, 1, 2, 4)
)
```

![](indices-and-masks_files/figure-html/unnamed-chunk-4-1.png)

[`r_dark_subtract()`](../reference/r_dark_subtract.md) is a simple
correction for haze. It subtracts the darkest value of each band. If you
work on a small crop, calculate the minimum on the full scene and pass
it on as `dark`.

``` r

image |>
  r_dark_subtract() |>
  terra::global("min") |>
  round(3)
#>       min
#> blue    0
#> green   0
#> red     0
#> nir     0
#> swir1   0
#> swir2   0
```

## From an index to a mask

[`otsu()`](../reference/otsu.md) finds the value which separates two
groups best, and [`r_harden()`](../reference/r_harden.md) applies it.

``` r

threshold <- otsu(vi$NDVI)
threshold
#> [1] 0.6064925

mask <- r_harden(vi$NDVI, threshold, above = TRUE)
```

The raw mask has single cells and small holes.
[`r_mask_patches()`](../reference/r_mask.md) removes patches with fewer
cells than `patch_size`, [`r_mask_fill()`](../reference/r_mask.md)
closes holes with up to `hole_size` cells.

``` r

clean <-
  mask |>
  r_mask_patches(patch_size = 20) |>
  r_mask_fill(hole_size = 20)

steps <- c(mask, clean)
names(steps) <- c("raw mask", "clean mask")
terra::plot(steps, col = "#0A7575", legend = FALSE, axes = FALSE)
```

![](indices-and-masks_files/figure-html/unnamed-chunk-7-1.png)

How many cells agree with the simulated forest?

``` r

agreement <- function(m) {
  terra::global(!is.na(m) == (forest == 1), "mean")[[1]]
}
round(c(raw = agreement(mask), clean = agreement(clean)), 3)
#>   raw clean 
#> 0.978 0.995
```

Choose the sizes with care: real patches and gaps below them are lost as
well.

[`r_mask_invert()`](../reference/r_mask.md) gives the area outside of
the mask.

## Several classes

[`r_reclassify_threshold()`](../reference/r_reclassify_threshold.md)
needs only the thresholds and the new values, not a full matrix.
[`r_reclassify_quantile()`](../reference/r_reclassify_threshold.md)
makes classes of the same size.

``` r

classes <- r_reclassify_threshold(vi$NDVI, c(0.5, 0.7), becomes = 1:3)
terra::freq(classes)[, c("value", "count")]
#>   value count
#> 1     1  2721
#> 2     2  1092
#> 3     3  2587

terra::freq(r_reclassify_quantile(vi$NDVI, n = 4))[, c("value", "count")]
#>   value count
#> 1     1  1600
#> 2     2  1600
#> 3     3  1600
#> 4     4  1600
```

[`r_smooth_modal()`](../reference/r_smooth_modal.md) smooths a map with
classes. Each cell gets the most frequent class around it.

``` r

smooth <- r_smooth_modal(classes, window = c(5, 3))

steps <- c(classes, smooth)
names(steps) <- c("classes", "smoothed")
terra::plot(
  steps, type = "classes", col = hcl.colors(4, "Greens 3", rev = TRUE)[2:4],
  levels = c("low", "medium", "high"), axes = FALSE, mar = c(1, 1, 2, 6)
)
```

![](indices-and-masks_files/figure-html/unnamed-chunk-10-1.png)

The class in the middle only consists of scattered cells here, so it
disappears.

## Polygons

``` r

stands <- r_vectorize(clean)
stands$area_ha <- round(as.numeric(sf::st_area(stands)) / 10000, 2)
stands[order(-stands$area_ha), ] |> head(3)
#> Simple feature collection with 3 features and 2 fields
#> Geometry type: POLYGON
#> Dimension:     XY
#> Bounding box:  xmin: 0 ymin: 130 xmax: 800 ymax: 800
#> Projected CRS: WGS 84 / UTM zone 32N
#>      NDVI                       geometry area_ha
#> 1.10    1 POLYGON ((650 780, 660 780,...   14.91
#> 1.3     1 POLYGON ((120 550, 130 550,...    5.53
#> 1.6     1 POLYGON ((230 770, 220 770,...    2.90
```
