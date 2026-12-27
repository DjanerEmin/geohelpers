#' Training data for a classification
#'
#' Takes a stratified random sample from a raster with classes (for example an
#' existing land cover map) and extracts the features at the same cells. Use the
#' result to fit a model and [r_predict()] to apply it.
#'
#' If the two rasters do not match, the classes are resampled to the features
#' with the nearest neighbour method. Call `set.seed()` first to get the same
#' sample again.
#'
#' @param classes raster with one layer of classes
#' @param features raster with the predictors
#' @param size number of samples per class
#'
#' @return Tibble with `class` (a factor) and one column per feature. Samples
#'   with missing features are dropped.
#' @export
#'
#' @examples
#' classes <- terra::rast(nrows = 10, ncols = 10, vals = rep(1:2, each = 50))
#' features <- c(classes * 10, classes * 100)
#' names(features) <- c("red", "nir")
#' r_sample_training(classes, features, size = 5)
r_sample_training <- function(classes, features, size = 500) {
  classes <- as_rast(classes)
  features <- as_rast(features)
  check_layers(classes, 1)

  if (!terra::compareGeom(classes, features, stopOnError = FALSE, messages = FALSE)) {
    classes <- terra::project(classes, features[[1]], method = "near")
  }
  samples <- terra::spatSample(
    classes, size, method = "stratified", na.rm = TRUE, cells = TRUE
  )

  out <- tibble::tibble(
    class = factor(samples[, 2]),
    tibble::as_tibble(terra::extract(features, samples[, 1]))
  )
  out[stats::complete.cases(out), ]
}
