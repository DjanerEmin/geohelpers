#' Apply a model to a raster
#'
#' A wrapper around [terra::predict()] for models whose `predict()` returns a
#' data frame, like those from tidymodels. It also works for models which return
#' a vector, such as `lm()`.
#'
#' @param r raster with the predictors. The layer names must be the same as in
#'   the training data.
#' @param model fitted model or workflow
#' @param ... further arguments to `predict()` of the model
#' @param filename,overwrite where to write the result
#'
#' @return Raster with the prediction. Classes are returned as a categorical
#'   raster. Cells with missing predictors are `NA`.
#' @export
#'
#' @examples
#' r <- terra::rast(nrows = 2, ncols = 2, vals = 1:4, names = "x")
#' model <- lm(y ~ x, data = data.frame(x = 1:3, y = c(2, 4, 6)))
#' terra::values(r_predict(r, model))
r_predict <- function(r, model, ..., filename = "", overwrite = FALSE) {
  classes <- NULL

  fun <- function(model, data, ...) {
    p <- stats::predict(model, data, ...)
    if (is.data.frame(p)) {
      p <- p[[1]]
    }
    if (is.character(p)) {
      stop("The model must return numbers or a factor.", call. = FALSE)
    }
    if (is.factor(p)) {
      classes <<- levels(p)
    }
    as.numeric(p)
  }

  out <- terra::predict(as_rast(r), model, fun = fun, ..., na.rm = TRUE)
  names(out) <- "prediction"
  if (!is.null(classes)) {
    levels(out) <- data.frame(value = seq_along(classes), prediction = classes)
  }
  write_rast(out, filename = filename, overwrite = overwrite)
}
