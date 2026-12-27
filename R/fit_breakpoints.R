#' Breakpoints in a time series
#'
#' Fits a piecewise linear model with `n` breakpoints, using the package
#' 'segmented'. `r_breakpoints()` does this for each cell of a raster time
#' series.
#'
#' The search for the breakpoints starts from random values. Call `set.seed()`
#' first to get the same result again. `r_breakpoints()` is slow, try it on a
#' small crop first.
#'
#' @param value numeric vector with the observations
#' @param date dates of the observations, as `Date` or numeric
#' @param n number of breakpoints
#' @param weights optional weights, for example from [fuzzy_membership()] on the
#'   month to give summer images more importance
#' @param r raster with one layer per date
#' @param dates vector of dates, one per layer, see [path_date()]
#' @param ... passed to [terra::writeRaster()]
#'
#' @return `fit_breakpoints()` returns a tibble with `n` rows and the columns
#'   `date` and `value` (the fitted value at the breakpoint).
#'
#'   `r_breakpoints()` returns a raster with the layers `date_1`, ..., `value_1`,
#'   .... The dates are days since 1970-01-01, turn them into dates with
#'   `as.Date(x, origin = "1970-01-01")`.
#'
#'   Both give `NA` if no breakpoints can be found.
#' @export
#'
#' @examplesIf requireNamespace("segmented", quietly = TRUE)
#' set.seed(1)
#' date <- as.Date("2020-01-01") + seq(0, 200, by = 10)
#' value <- c(rep(10, 10), 10 - 0:10) + rnorm(21, sd = 0.05)
#' fit_breakpoints(value, date, n = 1)
fit_breakpoints <- function(value, date, n = 2, weights = NULL) {
  need_package("segmented", "breakpoints")
  stopifnot(length(value) == length(date))
  is_date <- inherits(date, c("Date", "POSIXt")) || is.character(date)
  day <- date_number(date)

  est <- find_breakpoints(value, day, n = n, weights = weights)

  tibble::tibble(
    date = if (is_date) as.Date(est[seq_len(n)], origin = "1970-01-01") else est[seq_len(n)],
    value = est[n + seq_len(n)]
  )
}
