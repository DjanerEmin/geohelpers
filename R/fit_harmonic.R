#' Harmonic regression
#'
#' Fits a yearly (or other) cycle to a time series,
#' `mean + amplitude * cos(2 * pi * time / period - phase)`, for example to tell
#' an unusual NDVI from the normal seasonal course.
#'
#' @param value numeric vector with the observations, `NA`s are ignored
#' @param time time of the observations, as `Date` or numeric (for example the
#'   number of the month)
#' @param period length of a cycle in units of `time`: `365.25` for dates, `12`
#'   for months
#' @param fit result of `fit_harmonic()`
#'
#' @return `fit_harmonic()` returns a list with `mean`, `amplitude`, `phase`
#'   (in radians, 0 to 2 pi), `period` and `fitted`. The first three are `NA` if
#'   there are too few observations. `predict_harmonic()` returns a numeric
#'   vector.
#' @seealso [r_harmonic()] for rasters
#' @export
#'
#' @examples
#' month <- 1:24
#' ndvi <- 0.6 + 0.2 * cos(2 * pi * month / 12 - pi)
#' fit <- fit_harmonic(ndvi, month, period = 12)
#' fit$amplitude
#' predict_harmonic(fit, time = 25:27)
fit_harmonic <- function(value, time, period = 365.25) {
  stopifnot(length(value) == length(time), period > 0)
  time <- date_number(time)
  b <- harmonic_coef(value, harmonic_design(time, period))

  fit <- list(mean = b[1], amplitude = b[2], phase = b[3], period = period)
  fit$fitted <- predict_harmonic(fit, time)
  fit
}
