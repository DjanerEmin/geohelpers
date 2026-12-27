# Classification and accuracy

``` r

library(geohelpers)
```

Take training data from an old map, fit a model, classify a new image
and check how good the result is. This vignette uses a simple decision
tree from the package rpart.

## Simulated data

The true land cover, an image of it, and an old map with errors in 10 %
of the cells:

``` r

grid <- terra::rast(
  nrows = 80, ncols = 80, xmin = 0, xmax = 800, ymin = 0, ymax = 800,
  crs = "EPSG:32632"
)
noise <- function(sd = 1) terra::init(grid, \(n) rnorm(n, sd = sd))

truth <-
  noise() |>
  terra::focal(w = 15, fun = "mean", na.rm = TRUE) |>
  terra::focal(w = 15, fun = "mean", na.rm = TRUE) |>
  r_reclassify_quantile(n = 3)

# mean reflectance of water, meadow and forest
band <- function(means) terra::classify(truth, cbind(1:3, means))
image <- c(
  red = band(c(0.05, 0.10, 0.04)) + noise(0.025),
  nir = band(c(0.05, 0.40, 0.32)) + noise(0.07)
)

wrong <- terra::init(grid, \(n) runif(n)) < 0.1
old_map <- terra::ifel(wrong, terra::init(grid, \(n) sample(1:3, n, TRUE)), truth)
```

## Training data

[`r_sample_training()`](../reference/r_sample_training.md) takes the
same number of cells from each class and reads the image at these cells.

``` r

training <- r_sample_training(old_map, image, size = 200)
levels(training$class) <- c("water", "meadow", "forest")
head(training, 3)
#> # A tibble: 3 × 3
#>   class    red     nir
#>   <fct>  <dbl>   <dbl>
#> 1 water 0.0717 -0.0769
#> 2 water 0.0504  0.0397
#> 3 water 0.0204  0.119
table(training$class)
#> 
#>  water meadow forest 
#>    200    200    200
```

## Classify

[`r_predict()`](../reference/r_predict.md) applies the model to the
whole image. It also takes models which return a data frame, such as a
fitted workflow from tidymodels. Arguments for
[`predict()`](https://rdrr.io/r/stats/predict.html) are passed on.

``` r

model <- rpart::rpart(class ~ red + nir, data = training)
prediction <- r_predict(image, model, type = "class")
smooth <- r_smooth_modal(prediction, window = 5)
```

``` r

maps <- c(truth, terra::as.int(prediction), terra::as.int(smooth))
names(maps) <- c("truth", "prediction", "smoothed")
terra::plot(
  maps, type = "classes", levels = c("water", "meadow", "forest"),
  col = c("#4E6E8E", "#D1A24A", "#0A7575"), axes = FALSE, nc = 3,
  mar = c(1, 1, 2, 6)
)
```

![](classification_files/figure-html/unnamed-chunk-5-1.png)

## Accuracy

[`accuracy_assessment()`](../reference/accuracy_assessment.md) takes an
error matrix with the prediction in the rows and the reference in the
columns. With real data the reference comes from independent samples,
not from the training data.

``` r

label <- function(r) {
  factor(terra::values(r)[, 1], levels = 1:3, labels = c("water", "meadow", "forest"))
}
result <- accuracy_assessment(table(label(maps$smoothed), label(truth)))
result$classes
#> # A tibble: 3 × 3
#>   class   user producer
#>   <chr>  <dbl>    <dbl>
#> 1 water  0.980    0.974
#> 2 meadow 0.886    0.974
#> 3 forest 0.994    0.900
round(c(overall = result$overall, kappa = result$kappa), 2)
#> overall   kappa 
#>    0.95    0.92
```

- **User’s accuracy**: how much of a class on the map is correct?
- **Producer’s accuracy**: how much of a class in reality was found?

``` r

before <- accuracy_assessment(table(label(maps$prediction), label(truth)))
round(c(prediction = before$overall, smoothed = result$overall), 2)
#> prediction   smoothed 
#>       0.89       0.95
```

Smoothing helps here because the areas are much larger than the window.
In a landscape with narrow or small features it removes real detail, so
compare both versions.

## Summarise

The share of each class, and the most frequent class in an area:

``` r

area <- table(label(maps$smoothed))
percent_of_total(area, digits = 1)
#> 
#>  water meadow forest 
#>   33.2   36.7   30.2

majority(label(maps$smoothed)[1:500])
#> [1] water
#> Levels: water meadow forest
```

For large tables, [`df_split()`](../reference/df_split.md) makes chunks
which can be processed one by one:

``` r

df_split(training, n = 4) |> purrr::map_int(nrow)
#>   1   2   3   4 
#> 150 150 150 150
```
