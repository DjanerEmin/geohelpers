#' Harmonic regression for a raster time series
#'
#' `r_harmonic()` fits a cycle to each cell, `r_harmonic_predict()` gives the
#' expected values for any date. Subtract them from the images to see where the
#' vegetation is different from its normal seasonal course. To judge a new year,
#' fit the model to the years before only.
#'
#' @inheritParams fit_harmonic
#' @param r raster with one layer per date
#' @param dates dates (or numeric time steps), one per layer of `r`, or the
#'   dates to predict
#' @param fit result of `r_harmonic()`
#' @param ... passed to [terra::writeRaster()]
#'
#' @return `r_harmonic()` returns a raster with the layers `mean`, `amplitude`
#'   and `phase`, `r_harmonic_predict()` one layer per date.
#' @export
#'
#' @examples
#' month <- 1:12
#' ndvi <- 0.6 + 0.2 * cos(2 * pi * month / 12 - pi)
#' r <- terra::rast(nrows = 1, ncols = 2, nlyrs = 12, vals = rep(ndvi, each = 2))
#'
#' fit <- r_harmonic(r, month, period = 12)
#' expected <- r_harmonic_predict(fit, month, period = 12)
#' r - expected
r_harmonic <- function(r, dates, period = 365.25, ...) {
  r <- as_rast(r)
  design <- harmonic_design(date_number(dates), period)
  check_layers(r, nrow(design))

  out <- terra::app(r, \(v) harmonic_coef(v, design))
  names(out) <- c("mean", "amplitude", "phase")
  write_rast(out, ...)
}
