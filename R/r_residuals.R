#' Residuals of a linear model between two rasters
#'
#' Fits `y ~ x` over all cells and returns the residuals as a raster.
#'
#' @param x raster with the predictor. If `y` is missing, a raster (or a list of
#'   rasters) with two layers, first the predictor and then the response.
#' @param y raster with the response
#' @param ... passed to [terra::writeRaster()]
#'
#' @return Raster with the residuals. Cells with `NA` in `x` or `y` are `NA`.
#' @export
#'
#' @examples
#' x <- terra::rast(nrows = 1, ncols = 4, vals = c(1, 2, 3, 4))
#' y <- terra::rast(nrows = 1, ncols = 4, vals = c(2, 4, 6, 9))
#' terra::values(r_residuals(x, y))
r_residuals <- function(x, y = NULL, ...) {
  x <- as_rast(x)
  if (is.null(y)) {
    check_layers(x, 2)
    y <- x[[2]]
    x <- x[[1]]
  }
  y <- as_rast(y)
  check_layers(x, 1)
  check_layers(y, 1)

  d <- data.frame(x = terra::values(x)[, 1], y = terra::values(y)[, 1])
  b <- stats::coef(stats::lm(y ~ x, data = d))

  out <- y - (b[["(Intercept)"]] + b[["x"]] * x)
  names(out) <- "residuals"
  write_rast(out, ...)
}
