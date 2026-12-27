# Apply a model to a raster

A wrapper around
[`terra::predict()`](https://rspatial.github.io/terra/reference/predict.html)
for models whose [`predict()`](https://rdrr.io/r/stats/predict.html)
returns a data frame, like those from tidymodels. It also works for
models which return a vector, such as
[`lm()`](https://rdrr.io/r/stats/lm.html).

## Usage

``` r
r_predict(r, model, ..., filename = "", overwrite = FALSE)
```

## Arguments

- r:

  raster with the predictors. The layer names must be the same as in the
  training data.

- model:

  fitted model or workflow

- ...:

  further arguments to
  [`predict()`](https://rdrr.io/r/stats/predict.html) of the model

- filename, overwrite:

  where to write the result

## Value

Raster with the prediction. Classes are returned as a categorical
raster. Cells with missing predictors are `NA`.

## Examples

``` r
r <- terra::rast(nrows = 2, ncols = 2, vals = 1:4, names = "x")
model <- lm(y ~ x, data = data.frame(x = 1:3, y = c(2, 4, 6)))
terra::values(r_predict(r, model))
#>      prediction
#> [1,]          2
#> [2,]          4
#> [3,]          6
#> [4,]          8
```
