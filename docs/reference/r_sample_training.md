# Training data for a classification

Takes a stratified random sample from a raster with classes (for example
an existing land cover map) and extracts the features at the same cells.
Use the result to fit a model and [`r_predict()`](r_predict.md) to apply
it.

## Usage

``` r
r_sample_training(classes, features, size = 500)
```

## Arguments

- classes:

  raster with one layer of classes

- features:

  raster with the predictors

- size:

  number of samples per class

## Value

Tibble with `class` (a factor) and one column per feature. Samples with
missing features are dropped.

## Details

If the two rasters do not match, the classes are resampled to the
features with the nearest neighbour method. Call
[`set.seed()`](https://rdrr.io/r/base/Random.html) first to get the same
sample again.

## Examples

``` r
classes <- terra::rast(nrows = 10, ncols = 10, vals = rep(1:2, each = 50))
features <- c(classes * 10, classes * 100)
names(features) <- c("red", "nir")
r_sample_training(classes, features, size = 5)
#> # A tibble: 10 × 3
#>    class   red   nir
#>    <fct> <int> <int>
#>  1 1        10   100
#>  2 1        10   100
#>  3 1        10   100
#>  4 1        10   100
#>  5 1        10   100
#>  6 2        20   200
#>  7 2        20   200
#>  8 2        20   200
#>  9 2        20   200
#> 10 2        20   200
```
